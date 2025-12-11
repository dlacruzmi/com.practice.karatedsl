@Login
Feature: Request para obtencion de token de usuario
 
 Background:
  * def urlIncompleto = "https://serverest.dev"
  * def urlCompleto = "https://serverest.dev/login"
  * def completarPath = "login"
  * def cabecera = read('classpath:resources/util/header/header.json')
  * def cuerpo = read('classpath:resources/util/body/bodyLogin.json')
 
@HappyPath @login
Scenario: Generación de token correctamente
   
   
   Given url urlIncompleto
   And path "login"
   And headers cabecera
   And request cuerpo
   When method post
   Then status 200
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/login/schemaResponseLogin.json')
   * match response == schemaResponse
   * match response.message == 'Login realizado com sucesso'
   * def authorization = response.authorization
   * match authorization contains 'Bearer '
   * match response.authorization == authorization

 @UnhappyPath
 Scenario Outline: Validación de estructura email

   * set cuerpo.email = '<valoresEmail>'
   * set cuerpo.password = '<valoresPassword>'

   Given url urlCompleto
   And headers cabecera
   And request cuerpo
   When method post
   Then status 400
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/login/schemaResponseIncorrectLogin.json')
   * match response == schemaResponse
   * match response.email == 'email deve ser um email válido'
   Examples:
   |valoresEmail| valoresPassword|
   |abc|def|
   |123|a1|
   |null|null|
   
  @UnhappyPath
  Scenario: Validación de campos vacios

   * set cuerpo.email = ''
   * set cuerpo.password = ''

   Given url urlCompleto
   And headers cabecera
   And request cuerpo
   When method post
   Then status 400
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/login/schemaResponseVacioLogin.json')
   * match response == schemaResponse
   * match response.email == 'email não pode ficar em branco'
   * match response.password == 'password não pode ficar em branco' 

  @UnhappyPath
  Scenario: Generación de token con valores invalidos

   * set cuerpo.email = 'abc@gmail.com'
   * set cuerpo.password = 'defg'

   Given url urlIncompleto
   And path completarPath
   And headers cabecera
   And request cuerpo
   When method post
   Then status 401
   * print response
   * def schemaResponse = read('classpath:resources/util/schema/login/schemaResponseInvalidLogin.json')
   * match response == schemaResponse
   * match response.message == 'Email e/ou senha inválidos'