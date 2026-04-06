package bdd;

import com.intuit.karate.junit5.Karate;

class ClockifyTest {

    @Karate.Test
    Karate testClockify() {
        return Karate.run("classpath:bdd/clockify")
                     .karateEnv("dev")
                     .tags("@clockify");
    }

}