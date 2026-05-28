Feature: Pruebas de la API PetStore

  Background:
    * def petId = 8574321

  Scenario: Añadir una mascota
    Given url 'https://petstore.swagger.io/v2/pet'
    And header Content-Type = 'application/json'
    And request
      """
      {
        "id": #(petId),
        "name": "Firulais",
        "status": "available",
        "photoUrls": []
      }
      """
    When method POST
    Then status 200
    And match response.id == petId
    And match response.name == 'Firulais'
    And match response.status == 'available'

  Scenario: Consultar la mascota por ID
    Given url 'https://petstore.swagger.io/v2/pet/' + petId
    And header Content-Type = 'application/json'
    When method GET
    Then status 200
    And match response.id == petId
    And match response.name == 'Firulais'

  Scenario: Actualizar nombre y estado de la mascota
    Given url 'https://petstore.swagger.io/v2/pet'
    And header Content-Type = 'application/json'
    And request
      """
      {
        "id": #(petId),
        "name": "Firulais Actualizado",
        "status": "sold",
        "photoUrls": []
      }
      """
    When method PUT
    Then status 200
    And match response.name == 'Firulais Actualizado'
    And match response.status == 'sold'

  Scenario: Consultar mascotas por estatus sold
    Given url 'https://petstore.swagger.io/v2/pet/findByStatus'
    And header Content-Type = 'application/json'
    And param status = 'sold'
    When method GET
    Then status 200
    And match response == '#[] #present'
    And match each response contains { id: '#number', status: '#string' }
    * def found = karate.filter(response, function(x){ return x.id == petId })
    * assert found.length > 0
    * match found[0].status == 'sold'
