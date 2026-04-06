Feature: Actualizar Time Entry en Clockify

  Background:
    * url config.baseURL
    * def headers = read('classpath:schema/clockify/headers.json')
    * header headers
    * def userInfo = callonce read('classpath:bdd/clockify/user/getUser.feature')
    * def workspaceId = userInfo.workspaceId
    * def projectInfo = callonce read('classpath:bdd/clockify/setup/getExistingProject.feature')
    * def projectId = projectInfo.projectId
    * def timeEntryUtil = call read('classpath:utils/timeEntryData.js')

  @clockify @timeEntries @update @crud
  Scenario: Actualizar un time entry existente
    * def createPayload = timeEntryUtil.build({ projectId: projectId })
    Given path 'workspaces', workspaceId, 'time-entries'
    And request createPayload
    When method post
    Then status 201
    * def timeEntryId = response.id

    * def updatePayload = { description: 'Actualización automática', billable: false, projectId: projectId, start: createPayload.start, end: createPayload.end, customAttributes: createPayload.customAttributes }
    Given path 'workspaces', workspaceId, 'time-entries', timeEntryId
    And request updatePayload
    When method put
    Then status 200
    * match response.description == updatePayload.description
    * match response.billable == updatePayload.billable
