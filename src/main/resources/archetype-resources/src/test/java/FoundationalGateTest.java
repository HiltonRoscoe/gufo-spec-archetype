package ${package};

import com.hiltonroscoe.gufo.harness.Bundled;
import com.hiltonroscoe.gufo.harness.gate.CoverageSpec;
import com.hiltonroscoe.gufo.harness.gate.CqSpec;
import com.hiltonroscoe.gufo.harness.gate.Gate;
import com.hiltonroscoe.gufo.harness.gate.PublicationTransform;
import org.junit.jupiter.api.Test;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Phase 1. The executable questions are the CqSpec records below.
 * The catalog is cq/foundational-cq.ttl.
 */
class FoundationalGateTest {

    private static final String NS = "${namespace}";
    private static final Path ROOT = Path.of(System.getProperty("project.root", ".")).toAbsolutePath();

    @Test
    void spinePassesTheGlobalGate() throws Exception {
        var files = List.of(
                ROOT.resolve("ontology/foundational.ttl"),
                ROOT.resolve("ontology/foundational-abox.ttl"));
        assertEquals(0, PublicationTransform.countSpecQuotes(NS + "specQuote", files));

        var catalog = Files.readString(ROOT.resolve("cq/foundational-cq.ttl"), StandardCharsets.UTF_8);
        var cqs = List.of(
                new CqSpec("kind-of-object", """
                        PREFIX gufo: <http://purl.org/nemo/gufo#>
                        PREFIX ${prefix}: <${namespace}>
                        PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
                        ASK WHERE { ${prefix}:Document rdfs:subClassOf gufo:Object }
                        """, 1),
                new CqSpec("sample-is-not-an-event", """
                        PREFIX gufo: <http://purl.org/nemo/gufo#>
                        PREFIX ${prefix}: <${namespace}>
                        ASK WHERE { ${prefix}:sample a gufo:Event }
                        """, 0));
        assertTrue(catalog.contains("${prefix}:Document rdfs:subClassOf gufo:Object"));
        assertTrue(catalog.contains("${prefix}:sample a gufo:Event"));

        var coverage = new CoverageSpec(
                ROOT.resolve("ontology/clauses.ttl"),
                ROOT.resolve("ontology/coverage.ttl"),
                null, null, null);
        var gate = Gate.withGufo(NS, files, Bundled.gufoOntology(), List.of(Bundled.gufoShapes()), cqs, coverage);
        var result = gate.run();
        assertTrue(result.passed(), result.report());
    }
}
