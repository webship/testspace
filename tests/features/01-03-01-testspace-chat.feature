Feature: The Test guide of Test Space
  As one of the people of the space
  I want to ask the Test guide things in the chat beside the page
  So that I get help without leaving what I am doing

  The test recipe answers with the Echo test model of Drupal AI.

  Background:
    Given I am a logged in user with the "QA lead" user
     When I go to "/"
     Then the avatar chatbot should be ready within 60 seconds

  Scenario: The chat offers what to ask, and a quick reply gets an answer
    Then the conversation starters should be offered
     And the chat should offer "Which scenarios failed last night?"
    When I press the quick reply "Yes"
    Then the avatar chatbot should answer "Input: Yes" within 30 seconds
