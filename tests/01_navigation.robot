*** Settings ***
Documentation   Test suite for header elements, top navigation menu, and footer navigation links.

Resource        ../resources/steps/common_steps.resource
Suite Setup     Start Browser Suite
Suite Teardown  Stop Browser Suite
Test Setup      Start Test Context
Test Teardown   Stop Test Context

*** Test Cases ***
Verify Page Header And Main Navigation Links
    Given the page title should contain "Automation Testing Practice"
    Then the main heading "Automation Testing Practice" should be visible
    And the subtitle "For Selenium, Cypress & Playwright" should be visible
    And the navigation links should be displayed    Home    Udemy Courses    Online Trainings    Blog    PlaywrightPractice

Navigate To Secondary Pages Via Header And Footer Links
    When the user clicks the "PlaywrightPractice" navigation link
    Then the browser should navigate to a URL containing "playwrightpractice.html"
    When the user returns to the home page and clicks the "Hidden Elements & AJAX" footer link
    Then the browser should navigate to a URL containing "gui-elements-ajax-hidden.html"
