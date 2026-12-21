*** Settings ***
Documentation   Test suite for static BookTable, dynamic task table, and paginated product table scenarios.

Resource        ../resources/steps/tables_steps.resource
Suite Setup     Start Browser Suite
Suite Teardown  Stop Browser Suite
Test Setup      Start Test Context
Test Teardown   Stop Test Context

*** Test Cases ***
Verify Static BookTable Structure And Content
    [Tags]    smoke
    Then the static BookTable should display the expected columns    BookName    Author    Subject    Price
    And the static BookTable should contain 6 book rows
    And the book "Master In Selenium" by author "Mukesh" should have a price of "3000"

Verify Dynamic Web Table Processes And Summary Metrics
    Then the dynamic task table should list the expected processes    Firefox    Chrome    System    Internet Explorer
    And the dynamic table summary metrics should be populated

Navigate Through Paginated Product Table And Select Items
    Then page 1 of the product table should display 5 items starting with "Smartphone"
    When the user selects the checkbox for "Laptop" on the current page
    And the user navigates to page "2" in the pagination controls
    When the user navigates to page "4" in the pagination controls
    Then the last item displayed on the current page should be "Wireless Mouse 20"
