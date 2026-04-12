package runners;

import com.intuit.karate.junit5.Karate;

class UserTestSuite {

    @Karate.Test
    Karate userTests() {
        return Karate.run("classpath:bdd")
                .tags("@user")
                .tags("~@wip", "~@skip", "~@broken");
    }
}
