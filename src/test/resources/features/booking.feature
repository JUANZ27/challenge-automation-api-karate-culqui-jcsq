@booking
Feature: Booking - GetBooking and UpdateBooking

  Background:
    * url baseUrl
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }
    * def createBookingRequest = read('classpath:data/create-booking.json')
    * def updateBookingRequest = read('classpath:data/update-booking.json')

    # Se obtiene token valido para escenarios que requieren autenticacion.
    Given path 'auth'
    And request { username: 'admin', password: 'password123' }
    When method POST
    Then status 200
    * def token = response.token

    # Se crea un booking de prueba para evitar dependencia de data externa.
    Given path 'booking'
    And request createBookingRequest
    When method POST
    Then status 200
    * def bookingId = response.bookingid
    * match bookingId == '#number'

  @happy
  Scenario: GetBooking - obtener una reserva existente por ID
    Given path 'booking', bookingId
    When method GET
    Then status 200
    And match response.firstname == createBookingRequest.firstname
    And match response.lastname == createBookingRequest.lastname
    And match response.totalprice == createBookingRequest.totalprice
    And match response.depositpaid == createBookingRequest.depositpaid
    And match response.bookingdates.checkin == createBookingRequest.bookingdates.checkin
    And match response.bookingdates.checkout == createBookingRequest.bookingdates.checkout
    And match response.additionalneeds == createBookingRequest.additionalneeds

  @unhappy
  Scenario: GetBooking - consultar una reserva inexistente
    Given path 'booking', 999999999
    When method GET
    Then status 404
    And match response == 'Not Found'

  @happy
  Scenario: UpdateBooking - actualizar una reserva existente con token valido
    Given path 'booking', bookingId
    And header Cookie = 'token=' + token
    And request updateBookingRequest
    When method PUT
    Then status 200
    And match response.firstname == updateBookingRequest.firstname
    And match response.lastname == updateBookingRequest.lastname
    And match response.totalprice == updateBookingRequest.totalprice
    And match response.depositpaid == updateBookingRequest.depositpaid
    And match response.bookingdates.checkin == updateBookingRequest.bookingdates.checkin
    And match response.bookingdates.checkout == updateBookingRequest.bookingdates.checkout
    And match response.additionalneeds == updateBookingRequest.additionalneeds

  @unhappy
  Scenario: UpdateBooking - actualizar una reserva sin token de autenticacion
    Given path 'booking', bookingId
    And request updateBookingRequest
    When method PUT
    Then status 403
    And match response == 'Forbidden'

  @unhappy
  Scenario: UpdateBooking - actualizar una reserva inexistente con token valido
    Given path 'booking', 999999999
    And header Cookie = 'token=' + token
    And request updateBookingRequest
    When method PUT
    Then status 405
