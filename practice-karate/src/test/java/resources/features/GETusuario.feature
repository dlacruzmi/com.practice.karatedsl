@GETusuarios
Feature: Request para obtencion de usuarios
 
 Background:

  * def urlCompleto = "https://serverest.dev/usuarios"
  * def cabecera = read('classpath:resources/util/header/header.json')

 
@HappyPath @getUsuario
Scenario: Obtención de usuarios registrados
   
   
   Given url urlCompleto
   And headers cabecera
   When method get
   Then status 200
   * print response
   * def schemaObjectUsuarios = read('classpath:resources/util/schema/GETusuarios/schemaObjectUsuarios.json')
   * def schemaResponse = read('classpath:resources/util/schema/GETusuarios/schemaResponse.json')
   * match response == schemaResponse
   * match response.quantidade == response.usuarios.length
   * match response.usuarios contains { nome: 'Fulano da Silva', email: 'fulano@qa.com', password: '#ignore', administrador: '#ignore', _id: '#ignore' }
   * match each response.usuarios == { administrador: 'true', nome: '#ignore', email: '#ignore', password: '#ignore', _id: '#ignore' }
   ##ignore permite ignorar los demas campos