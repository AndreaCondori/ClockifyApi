package runners;

import static org.junit.jupiter.api.Assertions.assertEquals;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;

class TestRunner {

    @org.junit.jupiter.api.Test
    void testAll() {

        String tags = System.getProperty("karate.options");

        Results results = Runner.path("classpath:bdd")
                .tags(tags == null ? "" : tags)
                .parallel(3);

        System.out.println("TAGS: " + tags);

        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}