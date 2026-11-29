Feature: The test runs and defects of a release in Test Space
  As one of the people of the space
  I want to see a release's test runs and defects on its page
  So that I know how its testing stands

  Scenario: A release shows its test runs and its defects
    Given I am a logged in user with the "Tester" user
     When I go to "/releases"
      And I click "Customer portal 1.5.0"
     Then I should see "Test runs and defects"
      And I should see "Customer portal 1.5.0: nightly run 212"
      And I should see "An expired one-time code is called a wrong code"

  Scenario: A test run shows its counts, its report and the scenarios that failed
    Given I am a logged in user with the "QA lead" user
     When I go to "/test-runs"
      And I click "Customer portal 1.5.0: nightly run 212"
     Then I should see "Failed scenarios and notes"
      And I should see "Sign in with an expired one-time code"
      And I should see "webship-js report"

  Scenario: A product owner does not see the team's people
    Given I am a logged in user with the "Product owner" user
     When I go to "/team"
     Then I should see "No team members yet."
      And I should not see "Priya Raman"
