# Clause-to-phase map

${specName}. Replace this heading with the edition, and name every corrigendum, erratum, and recommendation that is in force.

Pinned copies belong in `references/`. Write the clause map before adding classes beyond the placeholder.

## How this ontology refers to others

Decide one row of the reference table for each construct before the first axiom of that construct. Write the choice in the module comment.

| Construct | Relation | Where it is written |
|---|---|---|
| gUFO | Import | Every core module |
| Placeholder document | New IRI in this namespace | `ontology/foundational.ttl` |

How a class uses gUFO is recorded in `gufo-harness/docs/gufo-use-rules.md`.

## Phases

| Phase | Module | Leaves |
|---|---|---|
| P0 | `ontology/smoke-test.ttl` | Gate smoke. Not a spec clause. |
| P1 | `ontology/foundational.ttl` | 1, the placeholder leaf. Replace this row. |

The leaf enumeration is `ontology/clauses.ttl`. Coverage is `ontology/coverage.ttl`. One entry per leaf. Predicates are the `cov` vocabulary at `https://hiltonroscoe.com/ns/gufo/coverage#`. Individuals stay in this namespace, and coverage local names use `Coverage-`.

## Leaf rules

- A numbered section with no child section is a leaf.
- The opening of a section that has children is its own leaf when that opening states a normative definition.
- Status is `encoded`, `shacl-encoded`, `term-encoded`, `regex-encoded`, `recorded`, or `not-applicable`.
- `recorded` needs `nonAxiomatizationRationale`. A normative production is not closed by a boilerplate rationale.
- `not-applicable` is only a numeric limit, and the manifest leaf sets `numericLimit true`.

## Type / token

Settle type and token before axioms. Use a powertype where a schema declares types and instances hold tokens. Closed keyword sets are enumerations.
