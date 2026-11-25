# gUFO-${specName}

A gUFO specification ontology. Namespace `${namespace}`. Turtle prefix `${prefix}`.

The gate is `com.hiltonroscoe.gufo:gufo-harness`. This repository does not vendor gUFO or the gUFO shapes. `Bundled.gufoOntology()` and `Bundled.gufoShapes()` supply them. Manifest and registry terms are `https://hiltonroscoe.com/ns/gufo/coverage#`, prefix `cov`, from `com.hiltonroscoe.gufo:gufo-coverage`. Clause and coverage individuals stay in this namespace. The spine declares `cov:clauseNumber` and does not import the vocabulary. Glossary generation, content-model automata, and infoset lowering are not part of the harness. Add them here only when this specification needs them.

## Edition

Name the edition here, and every corrigendum, erratum, and recommendation that is in force. Put the pinned copy in `references/`. PDF editions add a dependency on `com.hiltonroscoe.gufo:gufo-harness-pdf`. HTML and XML editions add `com.hiltonroscoe.gufo:gufo-harness-html`.

## Gate

```powershell
.\ci\gate.ps1
```

The gate is the OWL 2 DL profile, HermiT consistency and coherence, gUFO SHACL, competency questions, and a coverage entry for every leaf. A phase passes only when all of them pass.

Definitions in the Turtle are original wording. `${prefix}:specQuote` is declared and unused.

When the gate fails, use `skills/ontology-inconsistency-triage/`. Fix a modeling error. Stop when the specification text does not force the reading.

## Layout

```
references/                    pinned edition (PDF files are gitignored)
ontology/foundational.ttl      Phase 1 spine. Imports gUFO. No domain class yet
ontology/foundational-abox.ttl Phase 1 examples. Empty until the first class
ontology/clauses.ttl           leaf manifest, empty until the clause map
ontology/coverage.ttl          one Coverage- entry per leaf, none yet
cq/                            competency-question catalogs
docs/clause-map.md             clause to phase map, written before any class
tests are under src/test/java
skills/ontology-inconsistency-triage/
ci/gate.ps1
```

Write the clause map before adding a class. Generation declares no domain class. Do not fill the empty spine with a `gufo:Kind` of `gufo:Object`. For each construct that also exists in another ontology, record import, subclass, alignment, citation, or a shared third ontology in the module comment before the axiom. Modules of this specification import one another. Do not add classes to another specification's namespace.

Each later phase is one module, one A-box, one catalog, and one gate test. A normative production is encoded, or recorded with a rationale that names an expressivity limit.
