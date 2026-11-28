import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.jetbrains.mps.openapi.model.SNode;
import org.jetbrains.mps.openapi.model.SReference;
import org.jetbrains.mps.openapi.language.SProperty;

/**
 * FlowCheck reasoner.
 * A Process is read as a directed graph G = (A, T): A = activities, T = transitions.
 *  - staticCheck(): context-sensitive / type rules (static semantics).
 *  - reason():      graph reasoning: reachability (least fixpoint of
 *                   Reachable(s,s), Reachable(s,a) & Edge(a,b) => Reachable(s,b)),
 *                   backward reachability to an end event, deadlocks,
 *                   Tarjan SCCs (cycles without exit), precedence rules.
 *  - simulate():    operational semantics, S = (Q, ->, q0, F).
 *  - toJson():      structured report used by the generator.
 * Complexity of every graph pass: O(V + E).
 */
public class FlowAnalyzer {

  // ------------------------------------------------------------------ results
  public static class Report {
    public List<SNode> nodes = new ArrayList<SNode>();
    public List<String> messages = new ArrayList<String>();
    public List<Boolean> errors = new ArrayList<Boolean>();

    public void error(SNode node, String message) {
      nodes.add(node);
      messages.add(message);
      errors.add(Boolean.TRUE);
    }
    public void warning(SNode node, String message) {
      nodes.add(node);
      messages.add(message);
      errors.add(Boolean.FALSE);
    }
    public int size() {
      return nodes.size();
    }
    public SNode node(int i) {
      return nodes.get(i);
    }
    public String message(int i) {
      return messages.get(i);
    }
    public boolean isError(int i) {
      return errors.get(i).booleanValue();
    }
  }

  // ------------------------------------------------------- model access helpers
  public static String kind(SNode n) {
    return n == null ? "" : n.getConcept().getName();
  }

  public static List<SNode> children(SNode n, String role) {
    List<SNode> result = new ArrayList<SNode>();
    if (n == null) {
      return result;
    }
    for (SNode c : n.getChildren()) {
      if (c.getContainmentLink() != null && role.equals(c.getContainmentLink().getName())) {
        result.add(c);
      }
    }
    return result;
  }

  public static SNode child(SNode n, String role) {
    List<SNode> list = children(n, role);
    return list.isEmpty() ? null : list.get(0);
  }

  public static SNode ref(SNode n, String role) {
    if (n == null) {
      return null;
    }
    for (SReference r : n.getReferences()) {
      if (role.equals(r.getLink().getName())) {
        return r.getTargetNode();
      }
    }
    return null;
  }

  public static String prop(SNode n, String name) {
    if (n == null) {
      return null;
    }
    for (SProperty p : n.getProperties()) {
      if (name.equals(p.getName())) {
        String v = n.getProperty(p);
        if (v != null && v.indexOf('/') >= 0) {
          v = v.substring(v.lastIndexOf('/') + 1);
        }
        return v;
      }
    }
    return null;
  }

  public static String name(SNode n) {
    String v = prop(n, "name");
    return v == null ? "?" : v;
  }

  /** The activity a transition end points to (through its ActivityRef child). */
  public static SNode endpoint(SNode transition, String role) {
    return ref(child(transition, role), "activity");
  }

  // ------------------------------------------------------- condition semantics
  public static String typeOf(SNode dataObject) {
    String t = prop(dataObject, "type");
    return t == null ? "boolean" : t;
  }

  public static String operatorOf(SNode condition) {
    String op = prop(condition, "operator");
    if (op == null || op.equals("eq") || op.equals("==")) {
      return "eq";
    }
    if (op.equals("neq") || op.equals("!=")) {
      return "neq";
    }
    if (op.equals("lt") || op.equals("<")) {
      return "lt";
    }
    return "gt";
  }

  public static boolean isNumber(String s) {
    if (s == null) {
      return false;
    }
    try {
      Double.parseDouble(s.trim());
      return true;
    } catch (NumberFormatException e) {
      return false;
    }
  }

  public static boolean isBoolean(String s) {
    return "true".equals(s) || "false".equals(s);
  }

  /** Evaluates a guard with the initial values of the data objects (data is constant in FlowCheck). */
  public static boolean evaluate(SNode condition) {
    if (condition == null) {
      return true;
    }
    SNode variable = ref(condition, "variable");
    if (variable == null) {
      return true;
    }
    String left = prop(variable, "initialValue");
    String right = prop(condition, "value");
    String op = operatorOf(condition);
    if (left == null) {
      left = "";
    }
    if (right == null) {
      right = "";
    }
    if (typeOf(variable).equals("number") && isNumber(left) && isNumber(right)) {
      double a = Double.parseDouble(left.trim());
      double b = Double.parseDouble(right.trim());
      if (op.equals("eq")) {
        return a == b;
      }
      if (op.equals("neq")) {
        return a != b;
      }
      if (op.equals("lt")) {
        return a < b;
      }
      return a > b;
    }
    if (op.equals("neq")) {
      return !left.trim().equals(right.trim());
    }
    return left.trim().equals(right.trim());
  }

  // --------------------------------------------------------------- the graph
  public static class Graph {
    public List<SNode> activities = new ArrayList<SNode>();
    public Map<SNode, List<SNode>> succ = new HashMap<SNode, List<SNode>>();
    public Map<SNode, List<SNode>> pred = new HashMap<SNode, List<SNode>>();
    public List<SNode> starts = new ArrayList<SNode>();
    public List<SNode> ends = new ArrayList<SNode>();

    public Graph(SNode process, boolean onlyEnabled) {
      for (SNode a : children(process, "activities")) {
        activities.add(a);
        succ.put(a, new ArrayList<SNode>());
        pred.put(a, new ArrayList<SNode>());
        if (kind(a).equals("StartEvent")) {
          starts.add(a);
        }
        if (kind(a).equals("EndEvent")) {
          ends.add(a);
        }
      }
      for (SNode t : children(process, "transitions")) {
        SNode from = endpoint(t, "source");
        SNode to = endpoint(t, "target");
        if (from == null || to == null || !succ.containsKey(from) || !succ.containsKey(to)) {
          continue;
        }
        if (onlyEnabled && !evaluate(child(t, "condition"))) {
          continue;
        }
        succ.get(from).add(to);
        pred.get(to).add(from);
      }
    }

    /** Least fixpoint of Reachable(s,s) and Reachable(s,a) & Edge(a,b) => Reachable(s,b). BFS, O(V+E). */
    public Set<SNode> closure(List<SNode> seeds, Map<SNode, List<SNode>> edges, SNode removed) {
      Set<SNode> seen = new HashSet<SNode>();
      LinkedList<SNode> queue = new LinkedList<SNode>();
      for (SNode s : seeds) {
        if (s != removed && seen.add(s)) {
          queue.add(s);
        }
      }
      while (!queue.isEmpty()) {
        SNode a = queue.removeFirst();
        for (SNode b : edges.get(a)) {
          if (b != removed && seen.add(b)) {
            queue.add(b);
          }
        }
      }
      return seen;
    }

    public Set<SNode> reachable() {
      return closure(starts, succ, null);
    }

    public Set<SNode> canReachEnd() {
      return closure(ends, pred, null);
    }

    // Tarjan's strongly connected components, O(V+E).
    private int counter;
    private Map<SNode, Integer> index;
    private Map<SNode, Integer> low;
    private LinkedList<SNode> stack;
    private Set<SNode> onStack;
    private List<List<SNode>> components;

    public List<List<SNode>> sccs() {
      counter = 0;
      index = new HashMap<SNode, Integer>();
      low = new HashMap<SNode, Integer>();
      stack = new LinkedList<SNode>();
      onStack = new HashSet<SNode>();
      components = new ArrayList<List<SNode>>();
      for (SNode a : activities) {
        if (!index.containsKey(a)) {
          strongConnect(a);
        }
      }
      return components;
    }

    private void strongConnect(SNode v) {
      index.put(v, counter);
      low.put(v, counter);
      counter++;
      stack.push(v);
      onStack.add(v);
      for (SNode w : succ.get(v)) {
        if (!index.containsKey(w)) {
          strongConnect(w);
          low.put(v, Math.min(low.get(v), low.get(w)));
        } else if (onStack.contains(w)) {
          low.put(v, Math.min(low.get(v), index.get(w)));
        }
      }
      if (low.get(v).equals(index.get(v))) {
        List<SNode> component = new ArrayList<SNode>();
        SNode w = null;
        do {
          w = stack.pop();
          onStack.remove(w);
          component.add(w);
        } while (w != v);
        components.add(component);
      }
    }

    public boolean isCycle(List<SNode> component) {
      if (component.size() > 1) {
        return true;
      }
      SNode only = component.get(0);
      return succ.get(only).contains(only);
    }
  }

  // ------------------------------------------------------- static semantics
  public static Report staticCheck(SNode process) {
    Report r = new Report();
    List<SNode> activities = children(process, "activities");

    int startCount = 0;
    int endCount = 0;
    Set<String> names = new HashSet<String>();
    for (SNode a : activities) {
      if (kind(a).equals("StartEvent")) {
        startCount++;
      }
      if (kind(a).equals("EndEvent")) {
        endCount++;
      }
      if (!names.add(name(a))) {
        r.error(a, "Duplicate activity name '" + name(a) + "' in process '" + name(process) + "'");
      }
    }
    if (startCount != 1) {
      r.error(process, "Process '" + name(process) + "' must have exactly one start event (found " + startCount + ")");
    }
    if (endCount == 0) {
      r.error(process, "Process '" + name(process) + "' has no end event");
    }

    Set<String> dataNames = new HashSet<String>();
    for (SNode d : children(process, "dataObjects")) {
      if (!dataNames.add(name(d))) {
        r.error(d, "Duplicate data object name '" + name(d) + "'");
      }
      String value = prop(d, "initialValue");
      String type = typeOf(d);
      if (type.equals("number") && !isNumber(value)) {
        r.error(d, "Type error: '" + name(d) + "' is number but its initial value '" + value + "' is not a number");
      }
      if (type.equals("boolean") && !isBoolean(value)) {
        r.error(d, "Type error: '" + name(d) + "' is boolean but its initial value '" + value + "' is not true/false");
      }
    }

    for (SNode t : children(process, "transitions")) {
      SNode from = endpoint(t, "source");
      SNode to = endpoint(t, "target");
      if (from == null || to == null) {
        r.error(t, "Transition must have a source and a target activity");
        continue;
      }
      if (kind(from).equals("EndEvent")) {
        r.error(t, "Invalid transition: end event '" + name(from) + "' cannot have outgoing transitions");
      }
      if (kind(to).equals("StartEvent")) {
        r.error(t, "Invalid transition: start event '" + name(to) + "' cannot have incoming transitions");
      }
      SNode c = child(t, "condition");
      if (c != null) {
        checkCondition(c, r);
      }
    }

    // Roles: every responsible role must be played by at least one user.
    SNode model = process.getParent();
    Set<SNode> assignedRoles = new HashSet<SNode>();
    for (SNode as : children(model, "assignments")) {
      SNode role = ref(as, "role");
      if (role != null && ref(as, "user") != null) {
        assignedRoles.add(role);
      }
    }
    for (SNode a : activities) {
      if (kind(a).equals("Task") || kind(a).equals("Decision")) {
        SNode role = ref(a, "responsible");
        if (role == null) {
          r.warning(a, kind(a) + " '" + name(a) + "' has no responsible role");
        } else if (!assignedRoles.contains(role)) {
          r.error(a, "Role '" + name(role) + "' is responsible for '" + name(a) + "' but no user is assigned to it");
        }
      }
    }
    return r;
  }

  public static void checkCondition(SNode c, Report r) {
    SNode variable = ref(c, "variable");
    if (variable == null) {
      r.error(c, "Condition must refer to a data object");
      return;
    }
    String type = typeOf(variable);
    String op = operatorOf(c);
    String value = prop(c, "value");
    if (type.equals("boolean")) {
      if (op.equals("lt") || op.equals("gt")) {
        r.error(c, "Type error: operator '<'/'>' cannot be applied to boolean '" + name(variable) + "'");
      }
      if (!isBoolean(value)) {
        r.error(c, "Type error: boolean '" + name(variable) + "' compared with '" + value + "' (expected true/false)");
      }
    } else if (type.equals("number")) {
      if (!isNumber(value)) {
        r.error(c, "Type error: number '" + name(variable) + "' compared with non-numeric value '" + value + "'");
      }
    } else {
      if (op.equals("lt") || op.equals("gt")) {
        r.error(c, "Type error: operator '<'/'>' cannot be applied to text '" + name(variable) + "'");
      }
    }
  }

  // ----------------------------------------------------------------- reasoner
  public static Report reason(SNode process) {
    Report r = new Report();
    Graph all = new Graph(process, false);
    Graph enabled = new Graph(process, true);

    // 1. Structural reachability (all transitions).
    Set<SNode> reach = all.reachable();
    for (SNode a : all.activities) {
      if (!reach.contains(a) && !kind(a).equals("StartEvent")) {
        r.error(a, "Unreachable activity: no path from the start event to '" + name(a) + "'");
      }
    }

    // 2. Dead transitions: guard is always false with the declared data.
    for (SNode t : children(process, "transitions")) {
      SNode c = child(t, "condition");
      if (c != null && ref(c, "variable") != null && !evaluate(c)) {
        r.warning(t, "Dead transition: its condition is never true with the declared data values");
      }
    }

    // 3. Deadlocks: reachable, not an end event, no enabled outgoing transition.
    Set<SNode> reachEnabled = enabled.reachable();
    for (SNode a : enabled.activities) {
      if (reachEnabled.contains(a) && !kind(a).equals("EndEvent") && enabled.succ.get(a).isEmpty()) {
        r.error(a, "Deadlock: '" + name(a) + "' is not an end event and has no enabled outgoing transition");
      }
    }

    // 4. Termination: from every reachable activity some end event must be reachable.
    Set<SNode> toEnd = enabled.canReachEnd();
    for (SNode a : enabled.activities) {
      if (reachEnabled.contains(a) && !toEnd.contains(a) && !enabled.succ.get(a).isEmpty()) {
        r.error(a, "No path to an end event from '" + name(a) + "' (the process can never finish)");
      }
    }

    // 5. Cycles (Tarjan). A cycle with no exit is an infinite loop.
    for (List<SNode> comp : enabled.sccs()) {
      if (!enabled.isCycle(comp)) {
        continue;
      }
      boolean hasExit = false;
      for (SNode a : comp) {
        for (SNode b : enabled.succ.get(a)) {
          if (!comp.contains(b)) {
            hasExit = true;
          }
        }
      }
      String names = "";
      for (SNode a : comp) {
        names = names + (names.length() == 0 ? "" : ", ") + name(a);
      }
      if (hasExit) {
        r.warning(comp.get(0), "Cycle detected {" + names + "} (it has an exit, so it may terminate)");
      } else {
        r.error(comp.get(0), "Infinite loop: cycle {" + names + "} has no exit transition");
      }
    }

    // 6. Precedence rules: 'before' must be on every path from start to 'after'.
    for (SNode rule : children(process, "rules")) {
      SNode before = ref(rule, "before");
      SNode after = ref(rule, "after");
      if (before == null || after == null) {
        continue;
      }
      Set<SNode> withoutBefore = all.closure(all.starts, all.succ, before);
      if (withoutBefore.contains(after)) {
        r.error(rule, "Rule '" + name(rule) + "' violated: '" + name(after) + "' can be reached without passing through '" + name(before) + "'");
      }
    }
    return r;
  }

  /** Everything the editor should show: static semantics first, then reasoner findings. */
  public static Report checkAll(SNode process) {
    Report all = new Report();
    Report st = staticCheck(process);
    for (int i = 0; i < st.size(); i++) {
      all.nodes.add(st.node(i));
      all.messages.add("[static] " + st.message(i));
      all.errors.add(st.errors.get(i));
    }
    Report rs = reason(process);
    for (int i = 0; i < rs.size(); i++) {
      all.nodes.add(rs.node(i));
      all.messages.add("[reasoner] " + rs.message(i));
      all.errors.add(rs.errors.get(i));
    }
    return all;
  }

  // ------------------------------------------------------ operational semantics
  /** Runs the process step by step. State q = current activity; data is constant. */
  public static List<String> simulate(SNode process) {
    List<String> trace = new ArrayList<String>();
    Graph g = new Graph(process, true);
    if (g.starts.isEmpty()) {
      trace.add("ERROR: no start event");
      return trace;
    }
    SNode current = g.starts.get(0);
    Set<SNode> visited = new HashSet<SNode>();
    int step = 0;
    while (true) {
      trace.add("step " + step + ": " + kind(current) + " " + name(current));
      if (kind(current).equals("EndEvent")) {
        trace.add("FINISHED in end event '" + name(current) + "'");
        return trace;
      }
      if (!visited.add(current)) {
        trace.add("INFINITE LOOP: state '" + name(current) + "' repeated");
        return trace;
      }
      List<SNode> next = g.succ.get(current);
      if (next.isEmpty()) {
        trace.add("DEADLOCK at '" + name(current) + "'");
        return trace;
      }
      current = next.get(0);
      step++;
    }
  }

  // --------------------------------------------------------------- JSON report
  public static String quote(String s) {
    if (s == null) {
      return "null";
    }
    return "\"" + s.replace("\\", "\\\\").replace("\"", "\\\"") + "\"";
  }

  public static String nameList(Set<SNode> set, List<SNode> order) {
    String out = "";
    for (SNode a : order) {
      if (set.contains(a)) {
        out = out + (out.length() == 0 ? "" : ", ") + quote(name(a));
      }
    }
    return "[" + out + "]";
  }

  /** Readable label for report items: unnamed nodes (transitions, conditions) get a description. */
  public static String label(SNode n) {
    String k = kind(n);
    if (k.equals("Transition")) {
      return name(endpoint(n, "source")) + " -> " + name(endpoint(n, "target"));
    }
    if (k.equals("Condition")) {
      return "condition on " + name(ref(n, "variable"));
    }
    return name(n);
  }

  public static String reportJson(Report rep) {
    String out = "";
    for (int i = 0; i < rep.size(); i++) {
      out = out + (i == 0 ? "" : ",\n") + "        {\"severity\": " + quote(rep.isError(i) ? "error" : "warning")
          + ", \"element\": " + quote(label(rep.node(i))) + ", \"message\": " + quote(rep.message(i)) + "}";
    }
    return "[\n" + out + "\n      ]";
  }

  public static String processJson(SNode process) {
    Graph all = new Graph(process, false);
    Graph enabled = new Graph(process, true);
    Report st = staticCheck(process);
    Report rs = reason(process);
    int errorCount = 0;
    for (int i = 0; i < st.size(); i++) {
      if (st.isError(i)) {
        errorCount++;
      }
    }
    for (int i = 0; i < rs.size(); i++) {
      if (rs.isError(i)) {
        errorCount++;
      }
    }
    String trace = "";
    for (String line : simulate(process)) {
      trace = trace + (trace.length() == 0 ? "" : ", ") + quote(line);
    }
    return "    {\n"
        + "      \"process\": " + quote(name(process)) + ",\n"
        + "      \"valid\": " + (errorCount == 0) + ",\n"
        + "      \"activities\": " + all.activities.size() + ",\n"
        + "      \"transitions\": " + children(process, "transitions").size() + ",\n"
        + "      \"inferred\": {\n"
        + "        \"reachable\": " + nameList(all.reachable(), all.activities) + ",\n"
        + "        \"canReachEnd\": " + nameList(enabled.canReachEnd(), all.activities) + "\n"
        + "      },\n"
        + "      \"staticErrors\": " + reportJson(st) + ",\n"
        + "      \"reasonerFindings\": " + reportJson(rs) + ",\n"
        + "      \"simulation\": [" + trace + "]\n"
        + "    }";
  }

  public static String toJson(SNode processModel) {
    String out = "";
    for (SNode p : children(processModel, "processes")) {
      out = out + (out.length() == 0 ? "" : ",\n") + processJson(p);
    }
    return "{\n  \"model\": " + quote(name(processModel)) + ",\n  \"processes\": [\n" + out + "\n  ]\n}\n";
  }
}
