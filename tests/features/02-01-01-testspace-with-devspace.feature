@connected
Feature: Test Space and Dev Space on one site
  As a software team with its QA team
  I want Dev Space and Test Space to share their projects and releases
  So that a release shows how its testing stands to the people who build it

  These scenarios run on a site that has both templates: Dev Space is applied
  after Test Space (tests/README.md).

  Scenario: The Project lead of Dev Space sees a release's test runs and defects on its page
    Given I am a logged in user with the "Project lead" user
     When I go to "/releases"
      And I click "Customer portal 1.5.0"
     Then I should see "What changed"
      And I should see "Test runs and defects"
      And I should see "Customer portal 1.5.0: nightly run 212"
      And I should see "An expired one-time code is called a wrong code"

  Scenario: The dashboards of Dev Space list the test runs and defects
    Given I am a logged in user with the "Developer" user
     When I go to "/"
     Then I should see "Test runs and defects"
      And I should see "Customer portal 1.5.0: nightly run 212"
      And I should not see "No test runs or defects yet"
      And the chat panel should be titled "Dev guide"

  Scenario: The shared projects and releases are there once, with the tabs of both spaces
    Given I am a logged in user with the "QA lead" user
     When I go to "/releases"
     Then I should see 3 ".views-row" elements
      And I should see "Tickets"
      And I should see "Test runs"
      And the chat panel should be titled "Test guide"

  Scenario: An administrator gets one guide, the one of the template applied last
    Given I am a logged in user with the "Webmaster" user
     When I go to "/"
     Then I should see 1 ".ai-chat-panel" element
      And the chat panel should be titled "Dev guide"

  Scenario: A ticket of Dev Space can name the test run it comes from
    Given I am a logged in user with the "Developer" user
     When I go to "/node/add/ticket"
     Then I should see "Related to"
      And I should see "the test run or defect it comes from"
