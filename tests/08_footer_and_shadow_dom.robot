*** Settings ***
Documentation   Test suite for footer multi-section forms, Shadow DOM / nested Shadow DOM interactions, and the visitors counter widget.

Resource        ../resources/steps/footer_steps.resource
Suite Setup     Start Browser Suite
Suite Teardown  Stop Browser Suite
Test Setup      Start Test Context
Test Teardown   Stop Test Context

*** Test Cases ***
Submit All Three Footer Form Sections
    When the user submits footer section 1 with "Input 1"
    And the user submits footer section 2 with "Input 2"
    And the user submits footer section 3 with "Input 3"

Interact With Elements Inside Shadow DOM And Nested Shadow DOM
    [Tags]    smoke
    Then the text "Mobiles" should be accessible inside the root Shadow DOM
    And the text "Laptops" should be accessible inside the nested Shadow DOM
    When the user interacts with the Shadow DOM input "Shadow Test" and checkbox
    Then the Shadow DOM input should contain "Shadow Test" and the checkbox should be checked

Verify The Visitors Counter Widget
    Then the Visitors widget should display the visitor count
