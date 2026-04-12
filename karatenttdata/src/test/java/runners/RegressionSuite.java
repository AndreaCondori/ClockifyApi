package runners;

import com.intuit.karate.junit5.Karate;

class RegressionSuite {

    @Karate.Test
    Karate regressionTests() {
        return Karate.run("classpath:bdd")
                .tags("@regression")
                .tags("~@wip", "~@skip");
    }
}
