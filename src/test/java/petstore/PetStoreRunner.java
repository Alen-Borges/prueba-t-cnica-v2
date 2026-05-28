package petstore;

import com.intuit.karate.junit5.Karate;

class PetStoreRunner {

    @Karate.Test
    Karate testPets() {
        return Karate.run("classpath:petstore/pets/pets.feature")
                .outputHtmlReport(true)
                .reportDir("target/karate-reports");
    }
}
