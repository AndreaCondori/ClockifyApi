package bdd;

import com.intuit.karate.junit5.Karate;

class TestRunner {

    @Karate.Test
    Karate testFeatures() {
        // Leer propiedades del sistema para determinar qué ejecutar
        String env = System.getProperty("karate.env", "dev");
        String tags = System.getProperty("karate.tags", "");

        Karate karate = Karate.run("classpath:bdd").karateEnv(env);

        // Aplicar tags si se especifican
        if (!tags.isEmpty()) {
            karate = karate.tags(tags);
        }

        return karate;
    }
}
