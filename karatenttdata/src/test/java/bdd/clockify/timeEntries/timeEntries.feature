Feature: Flujo end-to-end CRUD de Time Entries en Clockify

  Background:
    * url config.baseURL
    * def headers = read('classpath:schema/clockify/headers.json')
    * header headers
    * def userInfo = callonce read('classpath:bdd/clockify/user/getUser.feature')
    * def workspaceId = userInfo.workspaceId
    * def userId = userInfo.userId
    * def projectInfo = callonce read('classpath:bdd/clockify/setup/getExistingProject.feature')
    * def projectId = projectInfo.projectId
    * def timeEntryUtil = call read('classpath:utils/timeEntryData.js')

  @clockify @timeEntries @e2e @regression
  Scenario: Flujo end-to-end CRUD completo de time entries
    * def payload = timeEntryUtil.build({ projectId: projectId })
    Given path 'workspaces', workspaceId, 'time-entries'
    And request payload
    When method post
    Then status 201
    * match response == read('classpath:schema/clockify/timeEntrySchema.json')['200']
    * match response.description == payload.description
    * match response.projectId == payload.projectId
    * def timeEntryId = response.id

    Given path 'workspaces', workspaceId, 'time-entries', timeEntryId
    When method get
    Then status 200
    * match response == read('classpath:schema/clockify/timeEntrySchema.json')['200']
    * match response.description == payload.description

    * def updatePayload = { description: 'Actualización automática', billable: false, projectId: projectId, start: payload.start, end: payload.end, customAttributes: payload.customAttributes }
    Given path 'workspaces', workspaceId, 'time-entries', timeEntryId
    And request updatePayload
    When method put
    Then status 200
    * match response.description == updatePayload.description

    Given path 'workspaces', workspaceId, 'time-entries', timeEntryId
    When method delete
    Then status 204

    Given path 'workspaces', workspaceId, 'time-entries', timeEntryId
    When method get
    Then status 404
