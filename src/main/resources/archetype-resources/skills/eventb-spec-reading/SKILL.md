---
name: eventb-spec-reading
description: >
  Formalize a behavioral sentence of a pinned specification as Event-B:
  Camille text plus an eventb-coverage row. Read the edition, not only the
  OWL definition. A machine may use a class from another ontology when the
  reasoned module imports it, and must not contradict a class it names. Use
  when the user asks to formalize specification behavior in Event-B, to
  continue an Event-B development, or whether a modeled concept can be
  refined. Do not use it to add an OWL class, to choose an import, or to
  triage a reasoner failure.
metadata:
  short-description: "Read a spec clause into Event-B"
---

# Read a specification into Event-B

`skills/ontologize-spec/SKILL.md` classifies the language. This skill states what an event changes, or in which state it may occur. The ontologies stay as they are. The pinned edition under `references/` is the sentence. The reasoned Turtle is the vocabulary the machine may name.

A transition may sit on a class that is not a `gufo:EventType`. The machine does not reclassify that class.

## When to use it

Use this skill when someone asks to formalize a specification's behavior in Event-B, to continue an Event-B development, or whether a modeled concept can be refined.

Leave these to the other skills:

- Adding a class, choosing an import, or writing a coverage rationale for a state-independent sentence: `skills/ontologize-spec/SKILL.md`.
- A reasoner, SHACL, or competency-question failure: `skills/ontology-inconsistency-triage/SKILL.md`.

## What this skill does not change

- Do not edit `ontology/`, `cq/`, or `cov:status`. A before/after sentence is not a new class and not a new `gufo:EventType`.
- Do not add an `owl:imports` so that a machine can name a class. If the reasoned module does not already import that ontology, the sentence is `recorded`.
- Do not import `https://hiltonroscoe.com/ns/gufo/eventb-coverage#` from a reasoned module. The registry stays under `eventb/`, beside `ontology/` and `cq/`.
- Do not add a translator, a second translator, a shared Event-B theory, an ontology-to-Rodin generator, or a behavior module. The translator is `com.hiltonroscoe.gufo.harness.eventb.CamilleToRodin` in `com.hiltonroscoe.gufo:gufo-harness-eventb`. Do not copy it into this repository, and do not widen it so that a formula will fit. A formula that class rejects is `recorded`, and the rationale is that rejection.
- Do not make the Rodin job a required check, and do not edit `gufo-ci`.
- Do not commit verbatim specification text. A rationale is an original sentence that names the clause.
- Do not commit a Rodin save: `.buc`, `.bum`, `.bpr`, `.bps`, `.bpo`, `.bcm`, `.bcc`.

## Imported concepts

A machine may use a class from another ontology when the reasoned module `owl:imports` that ontology, directly or through its import closure. The carrier is that class's IRI. `ebcov:subject` points at it. The machine does not redeclare the class in the specification namespace, and it does not restate the imported subclass, disjointness, cardinality, or inherence.

The closure is the Turtle a consumer loads. Read that module's `owl:imports` and follow them. An alignment triple is not an import. A citation record is not an import. A comment in `ontologize-spec` that disagrees with the Turtle is not the closure. Follow the Turtle.

For XQuery, `https://hiltonroscoe.com/ns/gufo/xquery#language` imports gUFO, markup, `https://hiltonroscoe.com/ns/gufo/xdm#`, and `https://hiltonroscoe.com/ns/gufo/xpath31#`. A constructor's node is `xdm:Node`. A query result is `xdm:Sequence`. A caught error is `xpath31:DynamicError`. Those are eligible carriers. `markup:alignsWith` from a query to `xml1:Element` does not make `xml1:Element` a carrier. XML, Namespaces, XPath 1.0, and the formal semantics of 14 December 2010 are citations. Functions and Operators, serialization, and a schema ontology are not imported. Their classes are not carriers.

The same test applies in every repository. Read this repository's reasoned module, then decide. A class outside the closure stays `recorded`, and the rationale names the ontology that was not imported.

## Procedure

1. **Pin the sentence.** Read the clause in the edition under `references/`. The coverage leaf's `cov:clauseNumber` is the way in. The `skos:definition` is not the sentence. Record the clause number. Paraphrase the sentence in the rationale.

2. **Classify the sentence.** Use one class from the table below. "One abstract machine per existing `gufo:EventType`" is not a class in this table.

   | Class | What the sentence does | Row |
   |---|---|---|
   | Transition | Distinguishes the state before an event from the state after it, or enables an event only in some states | `machine` or `refinement` |
   | Classification | True of the individuals with no before and no after: subclass, disjointness, cardinality, inherence, a closed enumeration, a functional link whose value is part of the individual | `left-in-owl` |
   | Shape | Order of parts of a static individual, or a cycle. A content particle, a clause list, an import graph | `left-in-owl`. Say the shape is not a phase |
   | Not imported | The after-state is a class outside the reasoned module's `owl:imports` closure | `recorded`, naming the ontology that was not imported |
   | Undetermined | Implementation-defined or implementation-dependent, with no determined after-state | `recorded` |
   | Already discharged | This development, or another development under `eventb/`, already carries the sentence | Point at that row. Do not write a second machine |

3. **Name the participants from the import closure.** For each carrier the event quantifies over, find the class in the reasoned module or in an ontology that module imports. `ebcov:subject` is that class's IRI. A set with no class, such as a phase partition or a feature-case partition, is machine state: the row has no subject, and the rationale says it is not a gUFO class and not a second enumeration of an OWL one.

4. **Run the conflict check** before writing Camille. On a conflict, record the sentence with the conflict as the rationale and continue with the next sentence. Do not edit the ontology to remove the conflict.

5. **Write one development.** A directory `eventb/<name>/` of Camille text: one context, one abstract machine, one concrete machine that refines it. The file opens with `context` or `machine`, and its stem is the component name. A context does not `EXTENDS` another context. A machine may `sees` a context already in the development when `CamilleToRodin` accepts that. The abstract event is the transition. The concrete events strengthen guards or add a flag. The gluing invariant is the link the proof discharges. A later guard on an event already in that development is another concrete machine in the same directory, refining the abstract event. A different transition is a new directory. This family's translator rejects `variant`, so a new transition is its own abstract event, not an event added beside a discharged one.

6. **Register the sentence.** One `ebcov:EventBCoverage` individual per sentence. The registry imports `https://hiltonroscoe.com/ns/gufo/eventb-coverage#` and does not import the reasoned module. That vocabulary is the ontology in HiltonRoscoe/gufo-eventb-coverage. Do not copy it into this repository, and do not invent a status. Individuals use this specification's prefix. Give clause number, status, subject or its absence, component, element, and, for a formalized row, each guard and action in the same spelling as the Camille text. A refused sentence is `left-in-owl` or `recorded` with the rationale. An error code is a guard on a transition that already exists. It is not its own development and not its own class.

7. **Check locally.** Translate the new directory with `com.hiltonroscoe.gufo.harness.eventb.CamilleToRodin`. Do not add that class, `CamilleProject`, or `EventBText` to this repository. The reasoned Turtle must not name `https://hiltonroscoe.com/ns/gufo/eventb-coverage#`. The Rodin job on the pull request is the proof.

`ebcov:status` is one of:

| Status | When |
|---|---|
| `context` | A shallow carrier set or axiom. `rodinComponent` and `rodinElement` required |
| `machine` | An abstract-machine event, variable, or invariant. Both required |
| `refinement` | A concrete event or gluing invariant. Both required |
| `recorded` | Behavioral, and not in this development. `rationale` required |
| `left-in-owl` | State-independent. The OWL module keeps it. `rationale` required |

## Conflict check

A machine contradicts the ontology when any of these is true. Each is a stop. Record the sentence and continue.

- A carrier set merges two classes the ontology keeps disjoint, or splits one class into two carriers. The caught error of a try stays the dynamic-error class the ontology names. A type error is not a second carrier beside it.
- The machine identifies a constructor with the node it builds, a declaration with the context component it sets, or a query text with the run. The phase may change. The individuals stay distinct. The node may be a class from an imported ontology. For XQuery that class is `xdm:Node`, and the constructor class stays disjoint from it.
- The carrier's class is outside the reasoned module's `owl:imports` closure, or the machine redeclares an imported class in the specification namespace.
- The machine turns a functional property into a before/after inside OWL. The property stays a functional link. "The value is absent until the event" is the machine variable.
- A constant copies an OWL enumeration and then disagrees with it. Copy the individuals only when a guard needs them, and leave them the source. A machine-state partition that is not that enumeration is allowed when the rationale says it is machine state.
- The machine restates subclass, disjointness, cardinality, or inherence. A shallow context carries the individuals a guard quantifies over, and nothing else.

An ambiguity the edition does not resolve is the same kind of stop. Record it as `left-in-owl` or `recorded` with the ambiguity. Do not ask the ontology skill to decide it.

## Still not formalized

- One event per error code. A code that disables an existing event is a guard. A code that only names a value computation stays in the appendix.
- Part order and cycles. They are shapes.
- An implementation-defined or implementation-dependent choice with no determined after-state.
- A result whose class lies outside the reasoned module's `owl:imports` closure.
- The XQuery Update Facility, until some ontology has named a pending-update event and the reasoned module imports that ontology. This skill does not add that class and does not add that import.

## Examples

These are examples of the check. They are not the only developments, and they are not instructions to recreate the machines.

- **Analysis before run.** `xquery31:QueryAnalysis` and `xquery31:QueryRun` name the events. Disjointness does not order them. The machine does. The result may be a carrier `xdm:Sequence`, because XDM is imported. `hasQueryResult` stays the functional link. Sequence structure stays out when this repository's translator cannot say it.
- **Try/catch.** The class is a `gufo:AbstractIndividualType`. The edition enables the catch only after a listed dynamic error, so that sentence is a machine. The machine does not reclassify the class. First-match among catch clauses is part order and stays `left-in-owl`.
- **A setter.** The class is the choice. A second declaration of the same setter is a static error, and the declaration initializes a context component. Those are transitions on the analysis event, guarded by the existing declaration class. The class is not edited. The declaration and the component stay distinct individuals.
- **A constructor.** The construction steps can be a phase. The built node is `xdm:Node`, because the language module imports XDM and the construction property ranges over that class. The machine uses that IRI. It does not declare a node class in the XQuery namespace, and it does not identify the constructor with the node. A serialization parameter stays out, because serialization is not imported.
- **FLWOR.** Clause order as a list is a shape. The tuple stream's stages are a before and an after, and they are eligible. Do not treat the whole section as a shape.
- **Fatal error.** `xml1:FatalError` during `xml1:Parse` stops normal delivery. Delivery is enabled only while the phase is normal. The fatal-error class stays a situation type. The machine does not add a delivery class.
- **Entity treatment.** The treatment table stays OWL. The machine sees the cells a guard needs. Recursion stays the SHACL shape.
