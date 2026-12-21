*** Settings ***
Documentation   Test suite for mobile labels, laptop external links, and HTTP status validation of broken links.

Resource        ../resources/steps/footer_steps.resource
Suite Setup     Start Browser Suite
Suite Teardown  Stop Browser Suite
Test Setup      Start Test Context
Test Teardown   Stop Test Context

*** Test Cases ***
Verify Mobile Labels And Laptop External Links
    Then the Mobile Labels section should display all brands
    And the Laptop Links section should point to their official domains

Verify HTTP Status Codes For Broken Links
    [Template]    Check Broken Link Status
    Errorcode 400    400
    Errorcode 401    401
    Errorcode 403    403
    Errorcode 404    404
    Errorcode 408    408
    Errorcode 500    500
    Errorcode 502    502
    Errorcode 503    503

*** Keywords ***
Check Broken Link Status
    [Arguments]    ${link_text}    ${expected_status}
    Then the broken link "${link_text}" should return HTTP status "${expected_status}"
