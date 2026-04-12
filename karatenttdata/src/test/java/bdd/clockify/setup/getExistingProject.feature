Feature: Obtener projectId existente de time entries

  Background:
    * url baseURL
    * def headers = read('classpath:schema/clockify/headers.json')
    * configure headers = headers
    * def userInfo = callonce read('classpath:bdd/clockify/user/getUser.feature')
    * def workspaceId = userInfo.workspaceId
    * def userId = userInfo.userId

  @clockify @setupGetProjectId 
  Scenario: Obtener projectId de time entries existentes
    Given path 'workspaces', workspaceId, 'user', userId, 'time-entries'
    When method get
    Then status 200
    * def existingProjectId = response.length > 0 ? response[0].projectId : '69d2daf9fd3a104989bf4e9f'
    * def projectId = existingProjectId 
    * print 'Project ID obtenido de time entries existentes:', existingProjectId

    