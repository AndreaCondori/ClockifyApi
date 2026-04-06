Feature: Consultar Time Entry específico en Clockify

  Background:
    * url config.baseURL
    * def headers = read('classpath:schema/clockify/headers.json')
    * header headers
    * def userInfo = callonce read('classpath:bdd/clockify/user/getUser.feature')
    * def workspaceId = userInfo.workspaceId
    * def projectInfo = callonce read('classpath:bdd/clockify/setup/getExistingProject.feature')
    * def projectId = projectInfo.projectId
    * def timeEntryUtil = call read('classpath:utils/timeEntryData.js')

  @clockify @timeEntries @get @crud
  Scenario: Consultar un time entry recién creado
    * def createPayload = timeEntryUtil.build({ projectId: projectId })
    Given path 'workspaces', workspaceId, 'time-entries'
    And request createPayload
    When method post
    Then status 201
    * def timeEntryId = response.id

    Given path 'workspaces', workspaceId, 'time-entries', timeEntryId
    When method get
    Then status 200
    * match response == read('classpath:schema/clockify/timeEntrySchema.json')['200']
    * match response.description == createPayload.description
