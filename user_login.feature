Feature: SauceDemo Login

  Scenario: Successful login with valid credentials
    Given I am on the SauceDemo login page
    When I enter a valid username and valid password
    And I click the login button
    Then I should be redirected to the inventory page

  Scenario: Login with invalid password
    Given I am on the SauceDemo login page
    When I enter a valid username and an invalid password
    And I click the login button
    Then I should see an error message indicating invalid credentials

  Scenario: Login with invalid username
    Given I am on the SauceDemo login page
    When I enter an invalid username and a valid password
    And I click the login button
    Then I should see an error message indicating invalid credentials

  Scenario: Login with empty username and password
    Given I am on the SauceDemo login page
    When I leave the username and password fields empty
    And I click the login button
    Then I should see an error message indicating required fields

  Scenario: Login with locked out user
    Given I am on the SauceDemo login page
    When I enter the locked out user's username and valid password
    And I click the login button
    Then I should see an error message indicating the user is locked out