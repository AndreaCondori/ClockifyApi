Feature: Consultar usuario de Clockify

  Background:
    * url baseURL 
    * def headers = read('classpath:schema/clockify/headers.json')
    * configure headers = headers

  @clockify @userClock @smoke
  Scenario: Obtener información del usuario autenticado
    Given path 'user'
    When method get
    Then status 200
    * match response == read('classpath:schema/clockify/getUserSchema.json')['200']
    
    * def userId = response.id
    * def workspaceId = response.activeWorkspace || response.defaultWorkspace
    * print 'User ID:', userId
    * print 'Workspace ID:', workspaceId