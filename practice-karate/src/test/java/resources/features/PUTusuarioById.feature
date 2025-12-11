@PUTusuarioById
Feature: Request para obtener usuario by Id
 
 Background:
 
  * def cabecera = read('classpath:resources/util/header/header.json')
  * def cuerpo = read('classpath:resources/util/body/bodyPUTbyId.json')
 
@HappyPath 
Scenario: Modificar usuario by Id
##Actualizar correo antes de ejecutar  
  * def responseRegistro = callonce read('classpath:resources/features/POSTusuario.feature@RegistroUsuario')
  * def idEsperado = responseRegistro.id

  * set cuerpo.email = "micorreo09006227@qa.com.pe"
   Given url pathCompletaComoVariable
   And path responseRegistro.id
   And request cuerpo
   When method put
   Then status 200
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/PUTusuarioById/schemaResponseValida.json')
   * match response == schemaResponse
   * match response.message == "Registro alterado com sucesso"

@UnhappyPath
Scenario Outline: Modificar usuario by Id invalido ( menor y mayor a 16 caracteristicas, con caracteres)

   Given url pathCompletaComoVariable
   And path '<valoId>'
   And request cuerpo
   When method put
   Then status 400
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/PUTusuarioById/schemaResponseInvalidEmail.json')
   * match response == schemaResponse
   * match response.message == 'Este email já está sendo usado'
   Examples:
   |valorId|
   |cas129310zas3as10oa123|
   |cas129310zas3as10o$asa|

@UnhappyPath
Scenario: Crear usuario by Id  ( menor a 16 caracteristicas)
##Actualizar correo antes de ejecutar
* set cuerpo.email = "pruebas414@correo.pe"
   Given url pathCompletaComoVariable
   And path 'cas129310zas'
   And request cuerpo
   When method put
   Then status 201
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/PUTusuarioById/schemaResponseRegistro.json')
   * match response == schemaResponse
   * match response.message == 'Cadastro realizado com sucesso'
   * def idEsperado = response._id
   * match response._id == idEsperado