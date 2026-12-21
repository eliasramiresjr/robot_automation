*** Settings ***
Documentation   Test suite for personal info inputs, radio buttons, checkboxes, dropdowns, and Date Pickers.

Resource        ../resources/steps/form_steps.resource
Suite Setup     Start Browser Suite
Suite Teardown  Stop Browser Suite
Test Setup      Start Test Context
Test Teardown   Stop Test Context

*** Test Cases ***
Fill Out Personal Information And Select Gender
    [Tags]    smoke
    When the user enters "Maria Silva" in the Name field
    And the user enters "maria.silva@example.com" in the Email field
    And the user enters "11999998888" in the Phone field
    And the user enters "123 Flower Street, New York" in the Address field
    And the user selects the "Female" gender radio button
    Then all personal information fields should retain "Maria Silva", "maria.silva@example.com", "11999998888", "123 Flower Street, New York"
    And the "Female" gender option should be selected

Select And Deselect Days Of The Week Checkboxes
    When the user checks the day checkboxes    Monday    Wednesday    Friday
    Then the day checkboxes should be checked    Monday    Wednesday    Friday
    When the user unchecks the "Wednesday" day checkbox
    Then the day checkboxes should be checked    Monday    Friday
    And the "Wednesday" day checkbox should be unchecked

Select Country And Multiple Options From Listboxes
    When the user selects "Brazil" from the Country dropdown
    And the user selects colors from the Colors multi-select list    Red    Blue
    And the user selects animals from the Sorted List    Cat    Dog    Lion
    Then "Brazil" should be selected in the Country dropdown
    And colors should be selected in the Colors list    Red    Blue
    And animals should be selected in the Sorted List    Cat    Dog    Lion

Select Dates Using Date Picker 1 And Date Picker 2
    When the user enters "12/25/2026" in Date Picker 1
    And the user selects day "15" of the current month from Date Picker 2
    Then Date Picker 1 should display "12/25/2026"
    And Date Picker 2 should display the selected date in dd/mm/yyyy format

Calculate Date Range Using Date Picker 3
    When the user sets the start date to "2026-12-01" and the end date to "2026-12-10" in Date Picker 3
    Then the page should display the calculated date range result
