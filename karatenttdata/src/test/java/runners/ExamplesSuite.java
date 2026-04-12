package runners;

import com.intuit.karate.junit5.Karate;

class ExamplesSuite {

    @Karate.Test
    Karate examplesTests() {
        return Karate.run("classpath:bdd/examples");
    }
}
