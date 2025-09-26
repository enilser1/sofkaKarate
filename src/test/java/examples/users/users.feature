Feature: sample karate test script
  for help, see: https://github.com/karatelabs/karate/wiki/IDE-Support

  Background:
    * url 'https://api.demoblaze.com'



#    --------------------POST-------------------


  Scenario: Crear un nuevo usuario en signup
    * def data =
      """
      {
        "username": "enilser20",
        "password": "MTIzNDU2"
      }
      """

    Given path 'signup'
    And request data
    When method post
    Then status 200

  Scenario: Intentar crear un usuario ya existente
    * def data =
      """
      {
        "username": "enilser2",
        "password": "MTIzNDU2"
      }
      """

    Given path 'signup'
    And request data
    When method post
    Then status 200

    * def errorMessage = response.errorMessage
    * print 'errorMessage is: ', errorMessage

  Scenario: Usuario y password correcto en login
    * def data =
      """
      {
        "username": "enilser20",
        "password": "MTIzNDU2"
      }
      """

    Given path 'login'
    And request data
    When method post
    Then status 200

    * def auth_token = response
    * print 'generated token is: ', auth_token



  Scenario: Usuario y password correcto en login
    * def data =
      """
      {
        "username": "enilser210",
        "password": "MTIzNDU2a"
      }
      """

    Given path 'login'
    And request data
    When method post
    Then status 200

    * def errorMessage = response.errorMessage
    * print 'errorMessage is: ', errorMessage


