*** Settings ***
Documentation   Test suite for single and multiple file upload functionality.

Resource        ../resources/steps/form_steps.resource
Suite Setup     Start Browser Suite
Suite Teardown  Stop Browser Suite
Test Setup      Start Test Context
Test Teardown   Stop Test Context

*** Test Cases ***
Upload A Single File
    When the user attaches a valid file to the single file upload input
    And the user clicks the Upload Single File button
    Then the page should confirm the single file upload

Upload Multiple Files
    When the user attaches multiple valid files to the multiple files upload input
    And the user clicks the Upload Multiple Files button
    Then the page should confirm that multiple files were uploaded
