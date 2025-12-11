@POSTusuario
Feature: Request para crear usuarios
 
 Background:
  
  * def urlCompleto = "https://serverest.dev/usuarios"
  * def cabecera = read('classpath:resources/util/header/header.json')
  * def cuerpo = read('classpath:resources/util/body/bodyPOSTusuario.json')
 
@HappyPath @RegistroUsuario 
Scenario: Registro de usuario
  #Actualizar numeral de correo para que no se repita, este caso servida de guia para el Get by Id 
  * set cuerpo.email = "micorreo9003527@qa.com.pe"

   Given url urlCompleto
   And headers cabecera
   And request cuerpo
   When method post
   Then status 201
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/POSTusuario/schemaResponseValida.json')
   * match response == schemaResponse
   * match response.message == 'Cadastro realizado com sucesso'
   * def id = response._id
   * match response._id == id

 @UnhappyPath
 Scenario: Validación de email repetido
   # se debe colocar un correo ya registrado, podria ser igual caso caso previo de registro
   * set cuerpo.email = "micorreo900012@qa.com.pe"

   Given url urlCompleto
   And headers cabecera
   And request cuerpo
   When method post
   Then status 400
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/POSTusuario/schemaResponseRepetidoEmail.json')
   * match response == schemaResponse
   * match response.message == 'Este email já está sendo usado'

@UnhappyPath
 Scenario: Validación de campos null

   * set cuerpo.nome = null
   * set cuerpo.email = null
   * set cuerpo.password = null
   * set cuerpo.administrador = null

   Given url urlCompleto
   And headers cabecera
   And request cuerpo
   When method post
   Then status 400
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/POSTusuario/schemaResponseVacioOrNull.json')
   * match response == schemaResponse
   * match response.nome == 'nome deve ser uma string'
   * match response.email == 'email deve ser uma string'
   * match response.password == 'password deve ser uma string'
   * match response.administrador == "administrador deve ser 'true' ou 'false'"

@UnhappyPath
 Scenario: Validación de campos vacios

   * set cuerpo.nome = ''
   * set cuerpo.email = ''
   * set cuerpo.password = ''
   * set cuerpo.administrador = ''

   Given url urlCompleto
   And headers cabecera
   And request cuerpo
   When method post
   Then status 400
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/POSTusuario/schemaResponseVacioOrNull.json')
   * match response == schemaResponse
   * match response.nome == 'nome não pode ficar em branco'
   * match response.email == 'email não pode ficar em branco'
   * match response.password == 'password não pode ficar em branco'
   * match response.administrador == "administrador deve ser 'true' ou 'false'"

   @UnhappyPath
 Scenario: Validación de email 

   * set cuerpo.email = "micorreo900010"

   Given url urlCompleto
   And headers cabecera
   And request cuerpo
   When method post
   Then status 400
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/POSTusuario/schemaResponseInvalidEmail.json')
   * match response == schemaResponse
   * match response.email == 'email deve ser um email válido'
Scenario: Validación de administrador 

   * set cuerpo.administrador = 0

   Given url urlCompleto
   And headers cabecera
   And request cuerpo
   When method post
   Then status 400
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/POSTusuario/schemaResponseInvalidAdministrador.json')
   * match response == schemaResponse
   * match response.administrador == "administrador deve ser 'true' ou 'false'"