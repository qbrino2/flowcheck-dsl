"""
inspect_mps.py - read-only inspector for the FlowCheck MPS project.

MPS stores models as XML (.mps). This script prints them in a human/AI-readable
form so a helper can VERIFY what was built in the MPS UI without
opening MPS. It never writes anything.

Usage (from the FlowCheck folder):
    python -I docs/tools/inspect_mps.py            # everything
    python -I docs/tools/inspect_mps.py structure  # one section
Sections: structure, editor, constraints, typesystem, textgen, sandbox, unresolved
"""
import glob
import os
import re
import sys
import xml.etree.ElementTree as ET

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
MODELS = os.path.join(ROOT, "languages", "flowcheck", "models")


def load(path):
    t = ET.parse(path).getroot()
    reg = {c.get("index"): c.get("name").split(".")[-1] for c in t.iter("concept")}
    names = {}
    for tag in ("property", "reference", "child"):
        for p in t.iter(tag):
            names[p.get("index")] = p.get("name")
    return t, reg, names


def props(n, names):
    return {names.get(p.get("role"), p.get("role")): p.get("value") for p in n.findall("property")}


def refs(n, names):
    return {names.get(r.get("role"), r.get("role")): r.get("resolve") for r in n.findall("ref")}


def structure():
    t, reg, names = load(os.path.join(MODELS, "flowcheck.structure.mps"))
    print("=== STRUCTURE (concepts, aliases, links) ===")
    for n in t.findall("node"):
        p, r = props(n, names), refs(n, names)
        kind = reg[n.get("concept")]
        flags = []
        if p.get("abstract"):
            flags.append("abstract")
        if p.get("rootable"):
            flags.append("root")
        print(f"\n[{kind}] {p.get('name')} {' '.join(flags)} extends={r.get('extends')} alias={p.get('conceptAlias')}")
        for ch in n.findall("node"):
            ck = reg[ch.get("concept")]
            cp, cr = props(ch, names), refs(ch, names)
            if ck == "LinkDeclaration":
                meta = "child" if cp.get("metaClass") else "ref"
                card = (cp.get("sourceCardinality") or "default").split("/")[-1]
                print(f"   {meta:5} {cp.get('role')} -> {cr.get('target')} [{card}]")
            elif ck == "PropertyDeclaration":
                print(f"   prop  {cp.get('name')} : {cr.get('dataType')}")
            elif ck == "InterfaceConceptReference":
                print(f"   implements {cr.get('intfc')}")
            elif ck == "EnumerationMemberDeclaration":
                print(f"   member {cp.get('name')} ({cp.get('presentation')})")


def editor():
    t, reg, names = load(os.path.join(MODELS, "flowcheck.editor.mps"))

    def show(n):
        k = reg.get(n.get("concept"), "?")
        p, r = props(n, names), refs(n, names)
        kids = [show(c) for c in n.findall("node")]
        if k == "CellModel_Constant":
            return repr(p.get("text"))
        if k == "CellModel_Property":
            return "{" + str(r.get("relationDeclaration")) + "}"
        if k == "CellModel_Collection":
            return "[" + " ".join(x for x in kids if x) + "]"
        if k in ("CellModel_RefCell", "CellModel_RefNode", "CellModel_RefNodeList"):
            inner = " ".join(x for x in kids if x)
            return f"%{r.get('relationDeclaration')}%" + (("->" + inner) if inner else "")
        if k == "CellModel_Table":
            return "TABLE(getTableModel)"
        if k.startswith("CellLayout") or k == "InlineEditorComponent":
            return " ".join(x for x in kids if x)
        return ""

    print("=== EDITOR (cell layouts) ===")
    for n in t.findall("node"):
        r = refs(n, names)
        main = [show(c) for c in n.findall("node")]
        print(f"{r.get('conceptDeclaration')}: {' | '.join(x for x in main if x)}")


def constraints():
    t, reg, names = load(os.path.join(MODELS, "flowcheck.constraints.mps"))
    print("=== CONSTRAINTS (scopes) ===")
    for root in t.findall("node"):
        concept = [r.get("resolve") for r in root.findall("ref")]
        for n in root.iter("node"):
            r = refs(n, names)
            if "applicableLink" in r:
                body = [x.get("resolve") for x in n.iter("ref") if x.get("resolve")]
                print(f"{concept} link {r['applicableLink']}: uses {body}")


def typesystem():
    t, reg, names = load(os.path.join(MODELS, "flowcheck.typesystem.mps"))
    print("=== TYPESYSTEM model roots ===")
    for n in t.findall("node"):
        print(f"[{reg.get(n.get('concept'))}] {props(n, names).get('name')}")


def textgen():
    path = os.path.join(MODELS, "flowcheck.textGen.mps")
    if not os.path.exists(path):
        print("=== TEXTGEN: none ===")
        return
    t, reg, names = load(path)
    print("=== TEXTGEN roots ===")
    for n in t.findall("node"):
        used = sorted({x.get("resolve") for x in n.iter("ref") if x.get("resolve")})
        print(f"[{reg.get(n.get('concept'))}] {props(n, names).get('name')} uses {used}")


def sandbox():
    print("=== SANDBOX / TEST MODELS (solutions/**.mps) ===")
    for path in glob.glob(os.path.join(ROOT, "solutions", "**", "*.mps"), recursive=True):
        t, reg, names = load(path)
        print(f"\n--- {os.path.relpath(path, ROOT)}")

        def walk(n, depth):
            k = reg.get(n.get("concept"), "?")
            p, r = props(n, names), refs(n, names)
            label = " ".join(f"{a}={b!r}" for a, b in p.items())
            rr = " ".join(f"{a}->{b}" for a, b in r.items())
            print("  " * depth + f"{k} {label} {rr}".rstrip())
            for c in n.findall("node"):
                walk(c, depth + 1)

        for n in t.findall("node"):
            walk(n, 1)


def unresolved():
    print("=== UNRESOLVED REFERENCES (should be 0 everywhere) ===")
    files = glob.glob(os.path.join(ROOT, "**", "*.mps"), recursive=True)
    for path in files:
        if "source_gen" in path or "classes_gen" in path:
            continue
        s = open(path, encoding="utf8").read()
        all_refs = re.findall(r"<ref [^>]*>", s)
        bad = [x for x in all_refs if " to=" not in x and " node=" not in x]
        print(f"{len(bad):4} unresolved / {len(all_refs):5} refs  {os.path.relpath(path, ROOT)}")


SECTIONS = {
    "structure": structure,
    "editor": editor,
    "constraints": constraints,
    "typesystem": typesystem,
    "textgen": textgen,
    "sandbox": sandbox,
    "unresolved": unresolved,
}

if __name__ == "__main__":
    wanted = sys.argv[1:] or list(SECTIONS)
    for name in wanted:
        SECTIONS[name]()
        print()
