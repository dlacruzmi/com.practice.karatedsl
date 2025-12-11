@GETusuarioById
Feature: Request para obtener usuario by Id
 
 Background:
 
  * def urlCompleto = "https://serverest.dev/usuarios"
  * def cabecera = read('classpath:resources/util/header/header.json')
 
@HappyPath 
Scenario: Obtener usuario by Id
  * def responseRegistro = callonce read('classpath:resources/features/POSTusuario.feature@RegistroUsuario')
  * def nomeEsperado = responseRegistro.cuerpo.nome
  * def emailEsperado = responseRegistro.cuerpo.email
  * def passwordEsperado = responseRegistro.cuerpo.password
  * def administradorEsperado = responseRegistro.cuerpo.administrador
  * def idEsperado = responseRegistro.id

   Given url urlCompleto
   And path responseRegistro.id
   When method get
   Then status 200
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/GETusuarioById/schemaResponseValida.json')
   * match response == schemaResponse
   * match response.nome == nomeEsperado
   * match response.email == emailEsperado
   * match response.password == passwordEsperado
   * match response.administrador == administradorEsperado
   * match response._id == idEsperado

  @UnhappyPath
  Scenario Outline: Obtener usuario by Id invalido ( menor y mayor a 16 caracteristicas, con caracteres)

   Given url urlCompleto
   And path '<valoId>'
   
   When method get
   Then status 400
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/GETusuarioById/schemaResponseInvalida.json')
   * match response == schemaResponse
   * match response.id == 'id deve ter exatamente 16 caracteres alfanuméricos'
   Examples:
   |valorId|
   |cas129310zas|
   |cas129310zas3as10oa123|
   |cas129310zas3as10o$asa|
