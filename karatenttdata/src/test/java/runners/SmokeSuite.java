package runners;

import com.intuit.karate.junit5.Karate;

class SmokeSuite {

    @Karate.Test
    Karate smokeTests() {
        return Karate.run("classpath:bdd")
                .tags("@smoke")
                .tags("~@wip", "~@skip");
    }
}
