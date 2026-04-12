Feature: Consultar Time Entry específico en Clockify

  Background:
    * url baseURL
    * def headers = read('classpath:schema/clockify/headers.json')
    * configure headers = headers
    * def userInfo = callonce read('classpath:bdd/clockify/user/getUser.feature')
    * def workspaceId = userInfo.workspaceId

  @clockify @timeEntries @getTimeEntry @crud @smokeTimeEntry
  Scenario: Consultar un time entry recién creado
    * def CreatedTimeEntryId = call read('classpath:bdd/clockify/timeEntries/createTimeEntry.feature@smokeCreateTimeEntry',)
    * def timeEntryId = CreatedTimeEntryId.timeEntryId 
    Given path 'workspaces', workspaceId, 'time-entries', timeEntryId
    When method get
    Then status 200
    * match response == read('classpath:schema/clockify/getTimeEntrie.json')['200']
    #* match response.description == createPayload.description
