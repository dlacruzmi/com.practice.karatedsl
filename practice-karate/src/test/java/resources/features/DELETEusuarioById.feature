@DELETEusuarioById
Feature: Request para eliminar usuario by Id
 
 Background:
 
  * def urlCompleto = "https://serverest.dev/usuarios"
  * def cabecera = read('classpath:resources/util/header/header.json')
 
@HappyPath 
Scenario: Eliminar usuario by Id
  #Actualizar el correo en el registro de usuario antes de ejecutar
  * def responseRegistro = callonce read('classpath:resources/features/POSTusuario.feature@RegistroUsuario')
  * def idEsperado = responseRegistro.id

   Given url urlCompleto
   And path responseRegistro.id
   When method delete
   Then status 200
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/DELETEusuarioById/schemaResponseValida.json')
   * match response == schemaResponse
   * match response.message == 'Registro excluído com sucesso'

  @UnhappyPath
  Scenario Outline: Eliminar usuario by Id invalido ( menor y mayor a 16 caracteristicas, con caracteres)

   Given url urlCompleto
   And path '<valoId>'
   When method delete
   Then status 200
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/DELETEusuarioById/schemaResponseValida.json')
   * match response == schemaResponse
   * match response.message == 'Nenhum registro excluído'
   Examples:
   |valorId|
   |cas129310zas|
   |cas129310zas3as10oa123|
   |cas129310zas3as10o$asa|
