# FlowCheck DSL — Project Handoff

> **Who this is for.** A teammate (and their AI assistant) taking over the
> FlowCheck project after the session of **2026-11-27** (night). Everything needed to
> finish the remaining work, verify it, and write the video script is in this file
> and in `docs/`. Read sections 0–3 first; everything else is reference.
>
> **Deadline: all deliverables are due 2026-11-28.**

---

## 0. Instructions for the AI assistant reading this

You are guiding a student who is **new to JetBrains MPS**. The previous session worked
well with these rules — keep them:

1. **Click-by-click instructions with a one-line "why" for each step.** Small chunks.
   Ask for a **screenshot** after any step whose UI might differ (new editors, new
   dialogs, first use of a feature). Never invent menu names: if unsure, ask for a
   screenshot first, or look the feature up in the MPS install (see §6.4).
2. **Verify, don't trust.** After the student builds something in MPS, run the
   read-only inspector and check the result in the XML-backed models:
   `python -I docs/tools/inspect_mps.py [structure|editor|constraints|typesystem|textgen|sandbox|unresolved]`
   (run from the `FlowCheck` folder). `unresolved` must report **0** everywhere.
3. **Commit after every finished phase** (local Git is already set up, see §5).
   Never commit `source_gen/`, `classes_gen/`, `.mps/workspace.xml` (already in `.gitignore`).
4. **Prefer "Paste as Java …" over hand-typing BaseLanguage.** Write plain Java,
   compile-check it with `javac` against the MPS OpenAPI jar (§6.4), put it on the
   clipboard (`Set-Clipboard` in PowerShell), and have the student paste it. Only
   the MPS-specific parts (smodel expressions like `node.transitions`, `error … -> …`
   statements) need to be typed by hand.
5. **Keep a progress number** (weighted table in §3) and update it after each step.
6. **Document as you go for the video** (§9.6): after each remaining task, append to
   `docs/video-notes.md` what was built, where it lives, what to show on screen.
7. MPS **auto-saves**; after language changes the student must **Rebuild Language**
   (right-click `flowcheck` → Rebuild Language) before the sandbox sees the change.

---

## 1. The assignment (summary of the official brief)

Course: **Compiladores**, Universidad El Bosque. Groups of 3–4. Tool: **JetBrains MPS**.
Build a **Domain-Specific Language with a reasoner**, and connect every MPS part to
**Theory of Computation**.

| MPS aspect | Theory | Required in our project |
|---|---|---|
| Structure | ASTs, tree grammars | metamodel: concepts, properties, children, references |
| Editor | concrete syntax, projectional editing (no parser, no ambiguity) | textual + at least one **non-textual** projection (table) |
| Constraints & Typesystem | context-sensitive grammars, static analysis, inference/checking rules | scoping + domain type checks |
| Reasoner & Generator | operational/denotational semantics, automata, logic, decidability | inference, cycle/conflict detection, simulation, translation |

**Four mandatory pillars**
- **A. Expressiveness:** 10–15 domain concepts, `extends`, concept **interfaces**,
  composition + references; ≥1 non-textual projection (`jetbrains.mps.lang.editor.table`).
- **B. Static semantics:** scoping rules + typesystem rules (inference or checking).
- **C. Reasoner (core, 30% of grade):** at least one of: consistency checker, inference
  engine, operational simulator. *(We implemented all three.)*
- **D. Practical use + generation:** a user writes a model in the Sandbox and gets a
  tangible artifact (code / JSON / XML / report).

**Milestones / deliverables**
- **Hito 1** – Research proposal, ≤4 pages PDF (problem, research question, formal AST,
  reasoner rules, roles). *Written* — see `Proyecto final compiladores.docx` one folder up.
- **Hito 2** – Git repo link with working MPS project + sandbox: **≥3 valid and ≥3
  invalid models** showing caught errors.
- **Hito 3** – Final repo with reasoner, generator and **unit tests in MPS
  (`jetbrains.mps.lang.test`)** validating both detected errors and inferences; plus a
  **12–15 min video** where **all members speak**:
  - 0:00–3:00 Problem & theory (domain, research question, MPS ↔ ToC mapping)
  - 3:00–7:00 Architecture in MPS (Structure, Editor projections, Typesystem, reasoner logic)
  - 7:00–12:00 Live demo in the Sandbox (edit a model live; reasoner detects, deduces, generates)
  - 12:00–15:00 Critical analysis (computational complexity, limitations, future work)

**Grading:** Theory 25% · Reasoner power 30% · MPS technical quality 25% · Video 20%.
Brief's advice: *small language, deep reasoner*; configure `.gitignore` for MPS.

---

## 2. Team, roles, domain

- **Team:** Santiago Montaño Guerra, Brian Noe Sánchez Osorio, Alejandro Sastoque Pardo.
- **Roles in the proposal:** Santiago – metamodel/Structure; Brian – Editor, Constraints,
  Typesystem; Alejandro – reasoner, simulator, Generator, tests. *(In practice, on
  2026-11-27 Alejandro built Structure → Generator in one session; see §3.)*
- **Domain:** business processes (activities, decisions, transitions, conditions,
  roles, users, data).
- **Research question (from the proposal):**
  *¿Cómo puede un DSL implementado en JetBrains MPS, mediante técnicas de análisis de
  grafos, inferencia lógica y sistemas de transición, verificar la consistencia
  estructural y semántica de procesos empresariales, identificar posibles bloqueos y
  simular su comportamiento?*

---

## 3. Status (end of 2026-11-27 session)

Weighted progress of the **whole project excluding the video**:

| Piece | Weight | Status | Earned |
|---|---|---|---|
| Hito 1 document | 5% | Written; fix role labels ("Santiiago", "Brian 2", "Alejandro 3"), mention deviations (§10), export PDF ≤4 pages | 4.5% |
| Structure | 10% | ✅ 15 concepts + 1 interface + 2 enums | 10% |
| Editor | 15% | ✅ all textual editors + **transitions table** + inspector view | 15% |
| Constraints (scoping) | 7% | ✅ 4 scopes (optional extra: §7.2) | 7% |
| Typesystem | 10% | ✅ `check_Process` checking rule (static + reasoner findings) | 10% |
| Reasoner | 25% | ✅ `FlowAnalyzer`: reachability, deadlocks, termination, Tarjan cycles, precedence rules, dead transitions, simulation | 22% |
| Generator | 10% | ✅ TextGen → `<Model>.json` report | 10% |
| Sandbox: 3 valid + 3 invalid | 5% | 1 valid (PurchaseFlow) | 1% |
| Tests (`lang.test`) | 10% | ❌ not started | 0% |
| GitHub repo | 3% | local Git only | 1.5% |
| **Total** | | | **≈ 81%** |

Project went from ≈7.5% (6 concepts, everything else empty) to ≈81% in this session.

> **Update 2026-11-28.** Done since this table: §7.1 + §7.3 (sandbox: 3 valid + 6 invalid,
> +4%), §7.2 (scopes for `Task`/`Decision.responsible` and `Assignment.user/role` →
> 7 scopes in total), §7.4 (tests, +10%). Tests live in solution `flowcheck.tests`
> (tests facet), model `flowcheck.tests@tests`: `DetectsErrors` + `ReasonerInferences`,
> **40 tests, all green** (run config "FlowCheck tests", or right-click the model → Run tests).
> Also done: §7.5 (`FlowAnalyzer.label()`: JSON shows `"Approve -> Pay"` / `"condition on approved"`
> instead of `"?"`) and `ScopesTest`s for the role/user scopes.
> Gotcha: an expected-message text must include the severity prefix
> (`Error: [reasoner] …`); the test runtime compares the message exactly.
> **Progress ≈ 95%.** Still open: §7.5 (optional), §7.6 GitHub, §7.7 PDF, video.

**Remaining work, in recommended order** (details in §7):
1. Small fixes in PurchaseFlow (5 min) — §7.1
2. Sandbox: 2 more valid + ≥3 invalid models (25 min) — §7.3
3. Tests with `jetbrains.mps.lang.test` (45–60 min) — §7.4
4. (Optional, recommended) extra scopes + JSON labels (15 min) — §7.2, §7.5
5. GitHub upload (10 min) — §7.6
6. Hito 1 PDF fix/export (10 min) — §7.7
7. Video notes → script → recording (§9)

---

## 4. Design (what exists and why)

### 4.1 Metamodel (Structure) — `languages/flowcheck/models/flowcheck.structure.mps`

| Concept | Kind | Extends / implements | Members |
|---|---|---|---|
| **ProcessModel** | **root** | INamedConcept | children `processes: Process[1..n]`, `roles: Role[0..n]`, `users: User[0..n]`, `assignments: Assignment[0..n]` |
| **Process** | | INamedConcept | prop `description`; children `activities: Activity[1..n]`, `transitions: Transition[0..n]`, `dataObjects: DataObject[0..n]`, `rules: Rule[0..n]` |
| **Activity** | **abstract** | INamedConcept | prop `description` |
| StartEvent (`start`) | | Activity | — |
| EndEvent (`end`) | | Activity | — |
| Task (`task`) | | Activity, **IHasResponsible** | — |
| Decision (`decision`) | | Activity, **IHasResponsible** | — |
| **IHasResponsible** | **interface** | — | ref `responsible: Role[0..1]` |
| **Transition** | | — | children `source: ActivityRef[1]`, `target: ActivityRef[1]`, `condition: Condition[0..1]` |
| **ActivityRef** | | — | ref `activity: Activity[1]` (*smart-reference wrapper*, needed by the table) |
| Condition (`when`) | | — | ref `variable: DataObject[1]`; props `operator: ComparisonOperator`, `value: string` |
| DataObject (`data`) | | INamedConcept | props `type: DataType`, `initialValue: string` |
| Role (`role`) | | INamedConcept | — |
| User (`user`) | | INamedConcept | — |
| Assignment (`assign`) | | — | refs `user: User[1]`, `role: Role[1]` |
| Rule (`rule`) | | INamedConcept | refs `before: Activity[1]`, `after: Activity[1]` |
| enum **DataType** | | | `boolean`, `number`, `text` |
| enum **ComparisonOperator** | | | `eq (==)`, `neq (!=)`, `lt (<)`, `gt (>)` |

(Aliases in parentheses are the keywords the user types.)

**Formal view (for the video/PDF).** Model `M = (P, A, T, C, U, R, D)`. Each process is a
directed graph `G = (A, T)`; a transition is `t = (aᵢ, aⱼ, c)` with optional guard `c`.
Children = composition (tree edges of the AST); references = cross-links that make the
AST a graph and need context to validate → constraints.

### 4.2 Concrete syntax (Editor) — `flowcheck.editor.mps`

```
model PurchaseFlow
roles:
  role Clerk
  role Manager
users:
  user ana
  user luis
assignments:
  assign ana as Clerk
  assign luis as Manager
process Purchase
description Approval of purchase orders
activities:
  start Begin
  task Request by Clerk
  decision Approve by Manager
  task Pay by Clerk
  end Done
data:
  data amount : number = 500
transitions:            ← rendered as a TABLE (source | target | condition)
  Begin   | Request |
  Request | Approve |
  Approve | Pay     | when amount > 100
  Approve | Done    |
  Pay     | Done    |
rules:
  rule R1 : Request before Pay
```

- Every concept has a textual editor (cell layouts listed by `inspect_mps.py editor`).
- **Non-textual projection:** in `Process_Editor` the transitions are a **table** built with
  `jetbrains.mps.lang.editor.table` (`CellModel_Table` + an `AbstractTableModel`:
  3 columns = `source`, `target`, `condition`; `insertRow` adds a Transition,
  `createElement` fills empty cells). Code in Appendix A.
- **Second projection of the same nodes:** `Process_Editor` → *inspected cell layout* =
  vertical list `% transitions %`. Select a process in the sandbox and the Inspector
  (Alt+2) shows the transitions as text. **This is how rows are added**: pressing Enter
  in an empty table did not work in MPS 2026.2, so transitions are added in the
  Inspector list (click `<< ... >>`, Ctrl+Space → Transition) and appear in the table
  instantly. Good video point: *one AST, two projections*.

### 4.3 Constraints (scoping) — `flowcheck.constraints.mps`

All four use the same pattern (context-sensitive rule: a name is valid only inside its
enclosing process):

```
ActivityRef.activity : return ListScope.forNamedElements(contextNode.ancestor<concept = Process>.activities);
Rule.before          : (same as above)
Rule.after           : (same as above)
Condition.variable   : return ListScope.forNamedElements(contextNode.ancestor<concept = Process>.dataObjects);
```

### 4.4 Typesystem — `flowcheck.typesystem.mps`

- `check_Process` (**checking rule**, applicable to `Process as process`):
  ```
  FlowAnalyzer.Report r = FlowAnalyzer.checkAll(process);
  for (int i = 0; i < r.size(); i++) {
    if (r.isError(i)) { error r.message(i) -> r.node(i); }
    else              { warning r.message(i) -> r.node(i); }
  }
  ```
  Messages prefixed `[static]` come from static semantics, `[reasoner]` from the reasoner.
- `FlowAnalyzer` (Java class, root of the typesystem model). Readable source:
  **`docs/reasoner/FlowAnalyzer.java`** (identical to what was pasted into MPS).
  It reads the model through the MPS OpenAPI (`SNode`, children by role name,
  references by link name, properties by name).

### 4.5 Static semantics (`FlowAnalyzer.staticCheck`) — exact messages

| Check | Severity | Message (after `[static] `) |
|---|---|---|
| exactly one start event | error (on process) | `Process 'X' must have exactly one start event (found N)` |
| at least one end event | error | `Process 'X' has no end event` |
| unique activity names | error | `Duplicate activity name 'X' in process 'P'` |
| unique data names | error | `Duplicate data object name 'X'` |
| number value is numeric | error | `Type error: 'X' is number but its initial value 'V' is not a number` |
| boolean value true/false | error | `Type error: 'X' is boolean but its initial value 'V' is not true/false` |
| transition endpoints set | error | `Transition must have a source and a target activity` |
| no edge out of an end | error | `Invalid transition: end event 'X' cannot have outgoing transitions` |
| no edge into a start | error | `Invalid transition: start event 'X' cannot have incoming transitions` |
| condition: `<`/`>` on boolean | error | `Type error: operator '<'/'>' cannot be applied to boolean 'X'` |
| condition: boolean vs non-bool | error | `Type error: boolean 'X' compared with 'V' (expected true/false)` |
| condition: number vs non-number | error | `Type error: number 'X' compared with non-numeric value 'V'` |
| condition: `<`/`>` on text | error | `Type error: operator '<'/'>' cannot be applied to text 'X'` |
| condition has variable | error | `Condition must refer to a data object` |
| task/decision has a role | warning | `Task 'X' has no responsible role` |
| role is played by some user | error | `Role 'R' is responsible for 'X' but no user is assigned to it` |

### 4.6 The reasoner (`FlowAnalyzer.reason`) — exact messages and theory

Two graphs are built per process: **all** transitions, and **enabled** transitions
(guard true under the declared data values; data is constant in FlowCheck).

| # | Analysis | Formal basis | Message (after `[reasoner] `) | Sev. |
|---|---|---|---|---|
| 1 | Reachability | least fixpoint of `Reachable(s,s)`, `Reachable(s,a) ∧ Edge(a,b) ⇒ Reachable(s,b)`; BFS **O(V+E)** | `Unreachable activity: no path from the start event to 'X'` | error |
| 2 | Dead transitions | guard evaluated with initial data values | `Dead transition: its condition is never true with the declared data values` | warning |
| 3 | Deadlock | `Reachable(a) ∧ ¬End(a) ∧ OutEnabled(a) = ∅` | `Deadlock: 'X' is not an end event and has no enabled outgoing transition` | error |
| 4 | Termination | backward reachability from end events (reverse graph), **O(V+E)** | `No path to an end event from 'X' (the process can never finish)` | error |
| 5 | Cycles | **Tarjan SCC**, **O(V+E)**; SCC with no outgoing edge = infinite loop | `Infinite loop: cycle {A, B} has no exit transition` (error) / `Cycle detected {A, B} (it has an exit, so it may terminate)` (warning) | err/warn |
| 6 | Precedence rules | `before` must lie on **every** path start→`after` ⇔ `after` unreachable in `G − {before}`; BFS **O(V+E)** | `Rule 'R' violated: 'B' can be reached without passing through 'A'` | error |

**Operational simulator (`simulate`)** — transition system `S = (Q, →, q₀, F)`:
Q = activities (data is constant, so the state is the current activity), q₀ = start
event, F = end events, `a → b` iff an **enabled** transition a→b exists. Deterministic
policy: take the first enabled transition. Stops on: end event (`FINISHED`), no enabled
transition (`DEADLOCK`), repeated state (`INFINITE LOOP` — with constant data a repeated
state means the run never ends). Output is a trace of `step i: Kind Name` lines.

**Decidability/complexity talking points:** every analysis is O(V+E) per process
(BFS/DFS/Tarjan); the whole check is linear in model size, so it can run on every
keystroke (MPS re-runs checking rules live). Properties are decidable here because the
state space is **finite** (|Q| = |A|, data constant). With mutable data / unbounded
counters reachability would become undecidable in general (Turing-complete processes),
and with finite but combinatorial data it explodes (state explosion; model checking is
PSPACE-complete for concurrent systems). That is the main limitation + future work.

### 4.7 Generator — `flowcheck.textGen.mps`

Our generator has no mapping rules, so `ProcessModel` roots reach **TextGen** unchanged.
`ProcessModel_TextGen`: extension `json`, body `append ${FlowAnalyzer.toJson(node)};`.
Run it: right-click the sandbox model → **Preview Generated Text** (shows the file in a
tab) or **Generate Model** (writes to `solutions/flowcheck.sandbox/source_gen/...`,
git-ignored). Sample output for PurchaseFlow (with guard `amount > 500`, i.e. Pay disabled):

```json
{
  "model": "PurchaseFlow",
  "processes": [
    {
      "process": "Purchase",
      "valid": true,
      "activities": 5,
      "transitions": 5,
      "inferred": {
        "reachable": ["Begin", "Request", "Approve", "Pay", "Done"],
        "canReachEnd": ["Begin", "Request", "Approve", "Pay", "Done"]
      },
      "staticErrors": [ ],
      "reasonerFindings": [
        {"severity": "warning", "element": "?", "message": "Dead transition: its condition is never true with the declared data values"}
      ],
      "simulation": ["step 0: StartEvent Begin", "step 1: Task Request", "step 2: Decision Approve", "step 3: EndEvent Done", "FINISHED in end event 'Done'"]
    }
  ]
}
```
(`"element": "?"` = unnamed node such as a Transition; fix in §7.5.)

---

## 5. Project layout, opening, Git

```
FlowCheck/                         ← MPS project root (open THIS folder in MPS)
  .gitignore                       ← ignores source_gen, classes_gen, test_gen, .mps/workspace.xml
  HANDOFF.md                       ← this file
  docs/reasoner/FlowAnalyzer.java  ← readable reasoner source (same code as in MPS)
  docs/tools/inspect_mps.py        ← read-only verifier (see §0)
  languages/flowcheck/
    flowcheck.mpl
    models/flowcheck.structure.mps | editor | constraints | typesystem | textGen | behavior(empty)
    generator/templates/...@generator.mps   (empty mapping config, by design)
  solutions/flowcheck.sandbox/
    models/flowcheck.sandbox.examples.mps   ← PurchaseFlow
```

- **MPS version: 2026.2** (project baseline 262). Installed at `C:\Program Files\JetBrains\MPS 2026.2`.
  Open with *Open* → select the `FlowCheck` folder → Trust Project. If a *Migration
  Assistant* appears you are on a different version — stop and install 2026.2.
- **Git (local, branch `master`)**, one commit per phase:
  ```
  Initial skeleton from teammate → Structure → Editors/ActivityRef/aliases →
  transitions table → sandbox + PurchaseFlow → constraints → reasoner →
  checking rule → TextGen JSON → handoff docs
  ```
  If MPS pops "add file to Git?" → **Add** (tick "don't ask again").

---

## 6. MPS know-how learned the hard way

### 6.1 Editing keys
Ctrl+Space = completion (use after every `.`); Enter = new item in a list / new cell in a
collection; **Ctrl+W** = grow selection, **Ctrl+Shift+W** = shrink; Alt+Enter =
intentions; Alt+2 = Inspector; Ctrl+L = add used language to the current model;
Ctrl+R = import a class/model by name; Ctrl+Z undo.

### 6.2 Gotchas we hit
- **Ctrl+W grows past what you want** → check the highlight before Delete (once deleted
  a whole `[- … -]` row; rebuilt it).
- In a list cell's Inspector, **`/empty cell:` set to `<choose cell model>`** produces
  "Abstract concept instance detected … EditorCellModel" → delete it back to `<default>`.
- **Table: Enter on `<<emptyTable>>` doesn't add rows** in our setup → use the inspector
  list (§4.2).
- When pasting code that mentions concepts, MPS shows **"Select Models to Import"** →
  click **Import**.
- Completion lists often show look-alike Java classes (`Process`, `ProcessBuilder` from
  `java.lang`): pick the entry whose right column names *our* model / the rule parameter
  (e.g. `process ^applicableNode`, `FlowAnalyzer. static access (flowcheck.typesystem)`).
- The sandbox data object was typed as **`" amount"`** (leading space) — rename it (§7.1).
- A message-less yellow bar on the right of the editor = warnings; hover to read.

### 6.3 Paste-as-Java workflow (big time saver)
Right-click a **model** in the Logical View → **Paste as Java Class**; inside a code block
right-click → **Paste as Java Statements** (also *Paste as Java Methods*). The pasted
Java resolves `java.util` / MPS OpenAPI automatically; fix leftovers with Alt+Enter → import.

### 6.4 Looking things up in the MPS install (for the AI)
- Language sources live in jars: e.g.
  `plugins/mps-core/languages/languageDesign/jetbrains.mps.lang.editor.table(-src|.runtime-src).jar`,
  `plugins/mps-testing/languages/languageDesign/jetbrains.mps.lang.test-src.jar`.
  `unzip -p <jar> .../structure/StructureAspectDescriptor.java` lists concepts + aliases;
  `.../intentions/*_Intention.java` gives the exact Alt+Enter menu texts.
- Compile-check Java before pasting (Windows paths in the classpath!). Use MPS's own JDK 21
  (`C:\Program Files\JetBrains\MPS 2026.2\jbr\bin\javac.exe`): a JDK 17 `javac` fails with
  "class file has wrong version 65.0".
  `javac -cp "C:\Program Files\JetBrains\MPS 2026.2\lib\mps-openapi.jar;C:\Program Files\JetBrains\MPS 2026.2\lib\annotations.jar" -d out File.java`
- Put text on the clipboard: PowerShell `Set-Clipboard -Value @' ... '@`.

---

## 7. Remaining work — step by step

### 7.1 Fix PurchaseFlow (5 min)
1. In `PurchaseFlow`, click the data object name `amount` (it is stored as `" amount"`),
   delete everything and retype `amount`.
2. In the table row `Approve | Pay`, change the condition value `500` → `100`
   (with `amount = 500`, `500 > 100` is true → no dead-transition warning, and the
   simulation goes through `Pay`). Expect **no red and no yellow**.
3. Commit: `git commit -am "Sandbox: clean PurchaseFlow"`.

### 7.2 (Recommended) two more scopes — roles/users per model (10 min)
Today `responsible`, `Assignment.user`, `Assignment.role` use the default scope (every
Role/User in the whole sandbox model). With several example roots in one model that
lets a task pick a role from another example. Add referent constraints exactly like §4.3:
- concept **Task** and **Decision** (or the interface **IHasResponsible**), link `responsible`:
  `return ListScope.forNamedElements(contextNode.ancestor<concept = ProcessModel>.roles);`
- concept **Assignment**, link `role`: same line; link `user`: `... ancestor<concept = ProcessModel>.users);`
(Open concept → Constraints tab → Concept Constraints → `<<referent constraints>>` → Enter →
pick link → `scope:` Ctrl+Space → function → paste the line → Import if asked. Rebuild.)

### 7.3 Sandbox models: ≥3 valid, ≥3 invalid (25 min)
**Fastest way:** in the Logical View select `PurchaseFlow` → Ctrl+C → select the
`examples` model → Ctrl+V; rename the copy (`model <name>`) and edit it. Keep each
example self-contained (its own roles/users/assignments). Name them `Valid1_…`,
`Invalid1_…` so the purpose is obvious in the video. After each one, check the
expected messages appear (hover the red/yellow marks) and preview the JSON.

Valid (no red):
- **Valid1_PurchaseFlow** – the existing one after §7.1.
- **Valid2_LeaveRequest** – roles `Employee`, `Boss` (both assigned to users);
  `start Begin; task Submit by Employee; decision Review by Boss; task Revise by Employee;
  end Approved`; transitions **in this order**: `Begin→Submit, Submit→Review,
  Review→Approved, Review→Revise, Revise→Submit` (no guards); `rule R1 : Submit before Approved`.
  Shows a **cycle with an exit** → one *warning*
  `Cycle detected {…} (it has an exit, so it may terminate)` and **no errors**; the
  simulation takes the first enabled transition (`Review→Approved`) and finishes.
  (Great for explaining Tarjan. Note: guards are evaluated with the constant data values,
  so a guarded loop edge would be either always on or always off.)
- **Valid3_Onboarding** – linear `start → task → task → end`, two roles, a `text` data object.

Invalid (each demonstrates one class of error; expected message in quotes):
- **Invalid1_Unreachable** – add `task Audit by Clerk` with no incoming transition →
  `[reasoner] Unreachable activity: no path from the start event to 'Audit'`.
- **Invalid2_Deadlock** – remove the transition `Pay → Done` →
  `[reasoner] Deadlock: 'Pay' is not an end event and has no enabled outgoing transition`.
- **Invalid3_InfiniteLoop** – transitions `Begin→A, A→B, B→A` (and `end Done` never
  reached) → `Infinite loop: cycle {…} has no exit transition`, `No path to an end event
  from 'A'`, `Unreachable activity … 'Done'`.
- **Invalid4_TypeErrors** – `data approved : boolean = yes` and condition
  `when approved > 5` → three `[static] Type error …` messages (initial value, operator,
  compared value). *Best example for "incompatibilidad de tipos".*
- **Invalid5_RulesAndRoles** – add transition `Request → Pay` (bypassing Approve) and rule
  `rule R2 : Approve before Pay` → `Rule 'R2' violated …`; add `role Auditor` with no
  assignment and make a task `by Auditor` → `Role 'Auditor' is responsible for … no user`.
- *(Optional)* **Invalid6_Structure** – a second `start`, a duplicate name, a transition
  out of the end event → the structural `[static]` errors.

Commit: `git add -A && git commit -m "Sandbox: valid and invalid example models"`.

### 7.4 Tests with `jetbrains.mps.lang.test` (45–60 min)
Concepts available in MPS 2026.2 (verified in the install): `NodesTestCase` (sections
`nodes` = `nodesToCheck`, `test methods`, `before tests`), annotations added by
intentions (Alt+Enter on a node inside a test case):
- **"Add 'Node Has Error' Test Annotation"** → `has error` (asserts the typesystem reports
  an error on that node);
- **"Add 'Node Has Warning' Test Annotation"** → `has warning`;
- **"Add Test Label Annotation"** → names a node so test methods can refer to it;
- **"Add Scope Test Annotation"** → tests a reference's scope (great for §4.3 scoping).

Plan (ask for screenshots at each new dialog):
1. Right-click project → New → **Solution** `flowcheck.tests`. Right-click it → New →
   **Model**; name `flowcheck.tests`, choose stereotype **`tests`** if a stereotype field
   exists (model name becomes `flowcheck.tests@tests`).
2. Model Properties → **Used Languages**: `jetbrains.mps.lang.test`, `flowcheck`
   (+ `jetbrains.mps.baseLanguage` if test methods need it). Module
   **Dependencies** of `flowcheck.tests`: add the language module `flowcheck`
   (so test methods can call `FlowAnalyzer`).
3. New root **NodesTestCase** `DetectsErrors`. In `nodes`, paste (Ctrl+V) copies of the
   invalid examples (§7.3) — or type small ProcessModels.
4. On each node that must be flagged, Alt+Enter → *Add 'Node Has Error' Test Annotation*
   (e.g. on `Audit`, on `Pay` in the deadlock example, on the `approved` data object,
   on the condition, on the rule). On valid examples add nothing (a NodesTestCase fails
   if there are **unexpected** errors — that validates the valid models too).
5. New root **NodesTestCase** `Inferences` with a valid model; label the ProcessModel with
   *Add Test Label Annotation* (e.g. `pm`), label the Process (e.g. `proc`). Add test
   methods, e.g.:
   - reachable set contains every activity:
     `assert FlowAnalyzer.toJson(pm).contains("\"reachable\": [\"Begin\", \"Request\"");`
   - simulation finishes: `assert FlowAnalyzer.simulate(proc).get(FlowAnalyzer.simulate(proc).size() - 1).startsWith("FINISHED");`
   - reasoner finds nothing on a valid model: `assert FlowAnalyzer.reason(proc).size() == 0;`
   (type `assert` + Ctrl+Space to see which assert statements exist; labels are typed by name.)
6. Optional: in a test with a Transition, Alt+Enter on the ActivityRef reference →
   *Add Scope Test Annotation* → list the expected activities → proves scoping.
7. Run: right-click the test model (or a test case) → **Run tests** (or the green gutter
   arrow). Screenshot the green results for the video. Commit.

### 7.5 (Optional) Readable element names in the JSON (10 min)
In `FlowAnalyzer`, unnamed nodes print as `?`. Add this method (Paste as Java Methods
inside the class) and in `reportJson` replace `name(rep.node(i))` with `label(rep.node(i))`:
```java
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
```
Update `docs/reasoner/FlowAnalyzer.java` too so docs match MPS.

### 7.6 GitHub (10 min)
1. Create an **empty** repo on GitHub (no README/.gitignore), e.g. `flowcheck-dsl`.
2. From the `FlowCheck` folder:
   ```
   git remote add origin https://github.com/<user>/flowcheck-dsl.git
   git push -u origin master
   ```
3. Add teammates as collaborators; put the link in the deliverable. Consider adding a short
   `README.md` (what FlowCheck is, how to open in MPS 2026.2, where the examples/tests are).

### 7.7 Hito 1 PDF (10 min)
In `Proyecto final compiladores.docx`: fix role labels, and add a short note on design
decisions that changed (§10). Export to PDF (≤4 pages).

---

## 8. How to demo (useful for testing and for the video)

1. Open `PurchaseFlow` → valid, nothing red.
2. Live-edit: change `amount` initial value to `abc` → red `[static] Type error …`; revert.
3. Delete row `Pay → Done` (in the Inspector list) → red **Deadlock** on `Pay`; undo.
4. Add `task Audit by Clerk` without transitions → red **Unreachable**.
5. Change guard to `amount > 500` → yellow **Dead transition**; the JSON simulation now
   skips `Pay`.
6. Right-click model → **Preview Generated Text** → show the JSON (inferred sets,
   findings, simulation trace).
7. Show the Inspector list + table side by side (two projections of the same AST).
8. Run the tests → all green.

---

## 9. Video material (12–15 min, all three members speak)

### 9.1 Suggested speaker split
- **Santiago** – 0:00–3:00 problem, research question, theory mapping (+ Structure part of architecture).
- **Brian** – 3:00–7:00 architecture: Editor (text + table), Constraints, Typesystem.
- **Alejandro** – reasoner internals (end of architecture) + 7:00–12:00 live demo.
- **All** – 12:00–15:00 critical analysis (each takes one: complexity, limitations, future work).
(Adjust to who actually built/understands what; every member must speak.)

### 9.2 Section 1 (0:00–3:00) — problem & theory
- Problem: process diagrams don't guarantee logical consistency → unreachable activities,
  deadlocks, non-terminating loops, invalid transitions, wrong role assignments.
- Why a DSL: domain vocabulary (task, decision, role…) + automatic formal checking.
- Research question (§2).
- Mapping table (§1) applied to FlowCheck:
  - **Structure ↔ AST / tree grammar:** concepts = nonterminals; children = composition
    (tree); references = cross-links (graph); `Activity` abstract + 4 subconcepts
    (inheritance); `IHasResponsible` interface; `ActivityRef` smart reference.
  - **Editor ↔ concrete syntax, projectional editing:** no parser → no ambiguity; the
    same AST shown as text, as a **table**, and as an inspector list.
  - **Constraints/Typesystem ↔ context-sensitive rules & static analysis:** scoping
    (names valid only inside their process), type rules for guards and data.
  - **Reasoner/Generator ↔ logic, graphs, automata, semantics:** Datalog-style fixpoint
    inference, Tarjan SCC, transition-system simulation (operational semantics), JSON
    generation (translational semantics).

### 9.3 Section 2 (3:00–7:00) — architecture tour (what to open on screen)
- `structure`: ProcessModel, Process, Activity (abstract) + subconcepts, IHasResponsible,
  Transition/ActivityRef, enums.
- `editor`: `Task_Editor` (simple), `Process_Editor` (vertical layout + **table** with its
  `AbstractTableModel`, inspected layout).
- `constraints`: `ActivityRef_Constraints` scope line (§4.3) — explain `ancestor<…>`.
- `typesystem`: `check_Process` (6 lines) → `FlowAnalyzer` (show `reason()`, Tarjan,
  `closure()` fixpoint, `simulate()`).
- `textGen`: `ProcessModel_TextGen` → `toJson`.

### 9.4 Section 3 (7:00–12:00) — live demo script
Follow §8. Narrate *what* the reasoner detects and *why* (e.g. "Pay has no enabled
outgoing transition and is not an end event, so ¬End(a) ∧ OutEnabled(a)=∅ holds → deadlock").
End with the JSON and the green test run.

### 9.5 Section 4 (12:00–15:00) — critical analysis
- **Complexity:** each analysis O(V+E) (BFS, reverse BFS, Tarjan, rule check = one BFS per
  rule → O(R·(V+E))). Live checking is feasible because it's linear.
- **Decidability:** finite state space (state = current activity, constant data) ⇒ all
  properties decidable. With mutable variables the state space becomes
  activities × data valuations (exponential; unbounded integers ⇒ undecidable in general).
- **Limitations (honest):** data is constant (no assignments), so guards are static;
  single token / no parallel gateways (no concurrency → no true concurrent deadlocks);
  simulation is deterministic (first enabled transition); `Rule` only expresses precedence;
  the table cannot add rows by Enter (inspector list used); reasoner implemented as Java
  inside the typesystem model rather than as MPS inference rules; JSON labels for unnamed
  nodes (if §7.5 not done).
- **Future work:** data updates in tasks + symbolic/abstract interpretation; parallel
  gateways → Petri nets / model checking (CTL/LTL); export to BPMN XML or executable code;
  graphical diagram projection (MPS diagrams); more rule kinds (mutual exclusion,
  separation of duties); quick-fixes (intentions) that repair detected errors.

### 9.6 Documentation to produce for the script (do this as you work)
Create **`docs/video-notes.md`** and, after each remaining task (examples, tests, any fix),
append a block:
```
## <component>
- What it is / theory concept:
- Where in MPS (model → root):
- What to show on screen (exact clicks):
- Key sentence to say:
- Screenshot/clip: docs/media/<file>.png
```
Also capture screenshots into `docs/media/`: structure list, Process_Editor with the table,
a sandbox model with the table, each invalid example with its hover message, the JSON
preview, the green test run. When everything is done, give the AI this file +
`docs/video-notes.md` + the official structure (§1) and ask it to write a **timed script
in Spanish** (the course language) split by speaker, 12–15 min (~130 words/min ⇒
~1,700–1,900 words), with on-screen actions in brackets.

---

## 10. Deviations from the Hito 1 proposal (mention in PDF/video)

- **15 concepts** instead of 14: added `ActivityRef` (needed so table cells are child nodes;
  also gives one scoping rule for both ends of a transition).
- `Condition` is a comparison `variable op value` over a `DataObject` (typed: boolean /
  number / text) — this is what the type rules check.
- `Rule` = precedence rule ("A before B"), verified on the graph.
- The reasoner runs inside a typesystem checking rule (live feedback) and is also called by
  the TextGen to produce the **JSON** report (as promised in the proposal).
- Data values are constant during a run (simplification that keeps the state space finite).

---

## Appendix A — code that lives inside MPS (for reference)

**Process_Editor → transitions table (`getTableModel`)**
```
return new AbstractTableModel() {
  public int getColumnCount() { return 3; }
  public int getRowCount() { return node.transitions.size; }
  public SNode getValueAt(int row, int column) {
    if (column == 0) { return node.transitions[row].source; }
    if (column == 1) { return node.transitions[row].target; }
    return node.transitions[row].condition;
  }
  public void insertRow(int row) { node.transitions.add new(Transition); }
  public void createElement(int row, int column) {
    if (column == 0) { node.transitions[row].source.set new(ActivityRef); }
    if (column == 1) { node.transitions[row].target.set new(ActivityRef); }
    if (column == 2) { node.transitions[row].condition.set new(Condition); }
  }
};
```
(Editor model uses language `jetbrains.mps.lang.editor.table`; class
`AbstractTableModel` from `jetbrains.mps.lang.editor.table.runtime`.)

**Scopes** — §4.3. **Checking rule** — §4.4. **TextGen** — §4.7.
**Reasoner** — `docs/reasoner/FlowAnalyzer.java`.
