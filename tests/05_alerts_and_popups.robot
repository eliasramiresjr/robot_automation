*** Settings ***
Documentation   Test suite for browser alerts, confirmation/prompt dialogs, new tab, and popup windows.

Resource        ../resources/steps/widgets_steps.resource
Suite Setup     Start Browser Suite
Suite Teardown  Stop Browser Suite
Test Setup      Start Test Context
Test Teardown   Stop Test Context

*** Test Cases ***
Handle A Simple Alert
    [Tags]    smoke
    When the user triggers and accepts the Simple Alert

Accept And Dismiss A Confirmation Alert
    When the user clicks Confirmation Alert and accepts the dialog
    Then the page should display confirmation text containing "OK"
    When the user clicks Confirmation Alert and dismisses the dialog
    Then the page should display confirmation text containing "Cancel"

Enter Text Into A Prompt Alert
    When the user enters "QA Tester" in the Prompt Alert and accepts
    Then the page should display confirmation text containing "QA Tester"

Open New Browser Tab And Popup Windows
    When the user opens a New Tab and returns to the main tab
    And the user opens Popup Windows
