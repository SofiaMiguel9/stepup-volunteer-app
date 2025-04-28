Feature: Event Management
  In order to coordinate volunteer activities
  As a community organizer
  I want to create, edit, search, filter, and apply for events

  Background:
    Given App is running

  Scenario: Create a new event
    When On the New Event page
    And Fill Title "Community Cleanup"
    And Select Event Type "Education and Youth Support"
    And Fill Location "Porto"
    And Enter Volunteers Needed "5"
    And Pick Start Date "2025-05-01"
    And Pick End Date "2025-05-02"
    And Enter Description "Help clean up the park"
    And Tap the Save button
    Then Should see an EventCard with title "Community Cleanup"
