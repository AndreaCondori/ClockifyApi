Feature: Crear Time Entry en Clockify

  Background:
    * url baseURL
    * def headers = read('classpath:schema/clockify/headers.json')
    * configure headers = headers
    * def userInfo = callonce read('classpath:bdd/clockify/user/getUser.feature@userClock')
    * def workspaceId = userInfo.workspaceId
    * def projectInfo = callonce read('classpath:bdd/clockify/setup/getExistingProject.feature')
    * def projectId = projectInfo.projectId
    * def timeEntryUtil = call read('classpath:utils/timeEntryData.js')

  @clockify @timeEntriesCreated @create @crud
  Scenario: Crear un nuevo time entry
    * def payload = timeEntryUtil.build({ projectId: projectId })
    Given path 'workspaces', workspaceId, 'time-entries'
    And request payload
    When method post
    Then status 201
    * match response == read('classpath:schema/clockify/timeEntrySchema.json')['200']
    * match response.description == payload.description
    * match response.projectId == payload.projectId
    * print 'Time entry creado:', response.id


  @smokeCreateTimeEntry @clockify @timeEntriesCreated @create @smokeTimeEntry
  Scenario: Crear un nuevo time entry con datos mínimos y sin validaciones
    * def payload = timeEntryUtil.build({ projectId: projectId })
    Given path 'workspaces', workspaceId, 'time-entries'
    And request payload
    When method post
    Then status 201
      * def timeEntryId = response.id
    * print 'Time entry creado con datos mínimos:', timeEntryId