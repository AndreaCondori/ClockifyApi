Feature: Eliminar Time Entry en Clockify

  Background:
    * url baseURL
    * def headers = read('classpath:schema/clockify/headers.json')
    * configure headers = headers
    * def userInfo = callonce read('classpath:bdd/clockify/user/getUser.feature')
    * def workspaceId = userInfo.workspaceId
    #* def projectInfo = callonce read('classpath:bdd/clockify/setup/getExistingProject.feature')
 #   * def projectId = projectInfo.projectId
    #* def timeEntryUtil = call read('classpath:utils/timeEntryData.js')

  @clockify @timeEntries @deleteTimeEntry @crud @smokeTimeEntry
  Scenario: Eliminar un time entry creado recientemente
    * def createdTimeEntryId = call read('classpath:bdd/clockify/timeEntries/createTimeEntry.feature@smokeCreateTimeEntry')
    * def timeEntryId = createdTimeEntryId.timeEntryId
    Given path 'workspaces', workspaceId, 'time-entries', timeEntryId
    When method delete
    Then status 204


