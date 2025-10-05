Feature: Eliminar ordenes

  @eliminarOrden
  Scenario: Eliminar una orden
    * call read('classpath:examples/storePet/post-orden.feature@creacionOrden')


    Given url 'https://petstore.swagger.io/v2/store/order/' + orderId
    And header Content-Type = 'application/json'
    When method delete
    Then status 200


    Given url 'https://petstore.swagger.io/v2/store/order/' + orderId
    When method get
    Then status 404