*** Settings ***
Documentation    BDD step definitions for the Data Entry Form, Date Pickers, and file upload scenarios.
Resource    ../pages/data_entry_form_page.resource
Resource    ../pages/file_upload_page.resource

*** Keywords ***
the user enters "${name}" in the Name field
    Fill Name Field    ${name}

the user enters "${email}" in the Email field
    Fill Email Field    ${email}

the user enters "${phone}" in the Phone field
    Fill Phone Field    ${phone}

the user enters "${address}" in the Address field
    Fill Address Field    ${address}

the user selects the "${gender}" gender radio button
    Select Gender Option    ${gender}

all personal information fields should retain "${name}", "${email}", "${phone}", "${address}"
    Verify Personal Info Fields    ${name}    ${email}    ${phone}    ${address}

the "${gender}" gender option should be selected
    Verify Gender Is Selected    ${gender}

the user checks the day checkboxes
    [Arguments]    @{days}
    FOR    ${day}    IN    @{days}
        Check Day Checkbox    ${day}
    END

the user unchecks the "${day}" day checkbox
    Uncheck Day Checkbox    ${day}

the day checkboxes should be checked
    [Arguments]    @{days}
    FOR    ${day}    IN    @{days}
        Verify Day Checkbox State    ${day}    ${True}
    END

the "${day}" day checkbox should be unchecked
    Verify Day Checkbox State    ${day}    ${False}

the user selects "${country}" from the Country dropdown
    Select Country By Label    ${country}

"${country}" should be selected in the Country dropdown
    Verify Selected Country    ${country}

the user selects colors from the Colors multi-select list
    [Arguments]    @{colors}
    Select Colors By Labels    @{colors}

colors should be selected in the Colors list
    [Arguments]    @{colors}
    Verify Selected Colors Contain    @{colors}

the user selects animals from the Sorted List
    [Arguments]    @{animals}
    Select Animals By Labels    @{animals}

animals should be selected in the Sorted List
    [Arguments]    @{animals}
    Verify Selected Animals Contain    @{animals}

the user enters "${date_str}" in Date Picker 1
    Enter Date Picker 1    ${date_str}

the user selects day "${day}" of the current month from Date Picker 2
    Select Day In Date Picker 2    ${day}

Date Picker 1 should display "${date_str}"
    Verify Date Picker 1 Value    ${date_str}

Date Picker 2 should display the selected date in dd/mm/yyyy format
    Verify Date Picker 2 Matches Format

the user sets the start date to "${start}" and the end date to "${end}" in Date Picker 3
    Set Date Range And Submit    ${start}    ${end}

the page should display the calculated date range result
    Verify Date Range Result Displayed

the user attaches a valid file to the single file upload input
    Attach Single File    ${EXECDIR}/data/sample_single.txt

the user clicks the Upload Single File button
    Submit Single File Upload

the page should confirm the single file upload
    Verify Single File Upload Confirmed

the user attaches multiple valid files to the multiple files upload input
    Attach Multiple Files    ${EXECDIR}/data/sample_multi_1.txt    ${EXECDIR}/data/sample_multi_2.txt

the user clicks the Upload Multiple Files button
    Submit Multiple Files Upload

the page should confirm that multiple files were uploaded
    Verify Multiple Files Upload Confirmed
