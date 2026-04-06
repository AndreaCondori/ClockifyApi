Feature: Consultar usuario de Clockify

  Background:
    * url config.baseURL
    * def headers = read('classpath:schema/clockify/headers.json')
    * header headers

  @clockify @user @smoke
  Scenario: Obtener información del usuario autenticado
    Given path 'user'
    When method get
    Then status 200
    * match response == read('classpath:schema/clockify/getUserSchema.json')['200']
    * def result = { userId: response.id, workspaceId: response.activeWorkspace || response.defaultWorkspace }
    * return result
