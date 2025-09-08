Feature: Shopping flow in SauceDemo

  Scenario: Login with valid user
    Given user is on login page
    When user enters "standard_user" and "secret_sauce"
    Then user should land on home page

  Scenario: Add product to cart
    Given user is logged in with "standard_user" and "secret_sauce"
    When user adds "Sauce Labs Backpack" to the cart
    Then the cart should show 1 item

  Scenario: Checkout the order
    Given user has a product in the cart
    When user proceeds to checkout
    Then order confirmation should be displayed
