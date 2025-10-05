Feature: Crear ordenes

  @creacionOrden
  Scenario: Crear una orden
    Given url 'https://petstore.swagger.io/v2/store/order'
    And request
    """
    {
    "id": 12345,
    "petId": 101,
    "quantity": 2,
    "shipDate": "2025-10-05T00:00:00.000Z",
    "status": "placed",
    "complete": true
    }
    """
    When method post
    Then status 200
    And match response.id == 12345
    And match response.status == 'placed'
    * def orderId = response.id