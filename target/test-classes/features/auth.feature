@auth
Feature: Auth - CreateToken

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  @happy
  Scenario: CreateToken con credenciales validas
    Given path 'auth'
    And request
      """
      {
        "username": "admin",
        "password": "password123"
      }
      """
    When method POST
    Then status 200
    And match response.token == '#string'
    And match response.token != ''

  @unhappy
  Scenario: CreateToken con credenciales invalidas
    Given path 'auth'
    And request
      """
      {
        "username": "admin",
        "password": "password_incorrecto"
      }
      """
    When method POST
    Then status 200
    And match response.reason == 'Bad credentials'
    And match response.token == '#notpresent'
