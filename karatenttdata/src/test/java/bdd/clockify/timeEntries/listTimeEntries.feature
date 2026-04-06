Feature: Listar Time Entries en Clockify

  Background:
    * url config.baseURL
    * def headers = read('classpath:schema/clockify/headers.json')
    * header headers
    * def userInfo = callonce read('classpath:bdd/clockify/user/getUser.feature')
    * def workspaceId = userInfo.workspaceId
    * def userId = userInfo.userId

  @clockify @timeEntries @list @smoke
  Scenario: Listar los time entries del usuario autenticado
    Given path 'workspaces', workspaceId, 'user', userId, 'time-entries'
    When method get
    Then status 200
    * match response == read('classpath:schema/clockify/listTimeEntriesSchema.json')['200']
    * match each response == read('classpath:schema/clockify/timeEntrySchema.json')['200']
