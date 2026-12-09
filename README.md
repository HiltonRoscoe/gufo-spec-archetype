# gUFO specification archetype

Starting point for a new gUFO specification ontology. The generated repository depends on `com.hiltonroscoe.gufo:gufo-harness` and contains the directory contract and a spine that passes the gate with no domain class. The spine imports gUFO and markup. The generated catalog, `cq/foundational-cq.ttl`, is the question list the gate runs. A negative entailment does not pass. HTML, XML, and text pinned in `references/` are re-extracted, and the committed manifest and provisions table must match. Domain modules are written after generation.

Install the coverage vocabulary and the harness first, from the sibling directories:

```powershell
..\gufo-coverage\mvnw.cmd -f ..\gufo-coverage\pom.xml install
..\gufo-harness\mvnw.cmd -f ..\gufo-harness\pom.xml install
.\mvnw.cmd install
```

Generate a repository:

```powershell
.\new-spec.ps1 -ArtifactId gufo-example -Prefix ex -SpecName Example -CopyrightPolicy iso
```

The script installs this archetype if needed and writes the new repository as a sibling directory. `-Namespace` defaults to `https://hiltonroscoe.com/ns/gufo/<name>#`. `-Package` defaults to the group id plus the artifact id with the leading `gufo-` and dashes removed.

The generated gate uses the packaged gUFO 1.0.0 and the gUFO shapes. It does not copy `Gate.java`. Manifest and registry terms are `https://hiltonroscoe.com/ns/gufo/coverage#`. The spine declares `cov:clauseNumber` and does not import that ontology. The generated test depends on `gufo-harness-html` and re-extracts the pinned edition. PDF extraction stays an optional module, added when the edition is a PDF.

Existing specification repositories keep their own gate copies until they are migrated. Migration steps are in the `gufo-harness` README.

## CI

GitHub Actions runs this repository's gate and an archetype self-test (generate a throwaway specification and gate it, including the generated CI files) on every pull request and push to `main`. The generated repository is CI-complete: the thin `gate`/`cascade`/`release` workflow callers, `ci/upstream.lock` pins, `ci/policy.properties`, and `ci/sync-deps.ps1` come from this archetype. `new-spec.ps1` takes a mandatory `-CopyrightPolicy` (`iso`, `w3c`, or `original`), written into the generated policy file, and optional `-CoverageRef`/`-HarnessRef`/`-MarkupRef` refs (defaults are `main`, the same refs as this repository's `ci/upstream.lock`).
