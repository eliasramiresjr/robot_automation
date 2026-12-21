*** Settings ***
Documentation    Page Object encapsulating interactions and validations for the Data Entry Form and Date Pickers.
Library     Browser
Resource    base_page.resource
Resource    ../elements/data_entry_form_elements.resource

*** Keywords ***
Fill Name Field
    [Arguments]    ${name}
    Fill Text    ${FORM_INPUT_NAME}    ${name}

Fill Email Field
    [Arguments]    ${email}
    Fill Text    ${FORM_INPUT_EMAIL}    ${email}

Fill Phone Field
    [Arguments]    ${phone}
    Fill Text    ${FORM_INPUT_PHONE}    ${phone}

Fill Address Field
    [Arguments]    ${address}
    Fill Text    ${FORM_INPUT_ADDRESS}    ${address}

Verify Personal Info Fields
    [Arguments]    ${name}    ${email}    ${phone}    ${address}
    Get Text    ${FORM_INPUT_NAME}       ==    ${name}
    Get Text    ${FORM_INPUT_EMAIL}      ==    ${email}
    Get Text    ${FORM_INPUT_PHONE}      ==    ${phone}
    Get Text    ${FORM_INPUT_ADDRESS}    ==    ${address}

Select Gender Option
    [Arguments]    ${gender}
    ${gender_lower}=    Evaluate    "${gender}".lower()
    Check Checkbox    id=${gender_lower}

Verify Gender Is Selected
    [Arguments]    ${gender}
    ${gender_lower}=    Evaluate    "${gender}".lower()
    Get Checkbox State    id=${gender_lower}    ==    ${True}

Check Day Checkbox
    [Arguments]    ${day}
    ${day_lower}=    Evaluate    "${day}".lower()
    Check Checkbox    id=${day_lower}

Uncheck Day Checkbox
    [Arguments]    ${day}
    ${day_lower}=    Evaluate    "${day}".lower()
    Uncheck Checkbox    id=${day_lower}

Verify Day Checkbox State
    [Arguments]    ${day}    ${expected_state}
    ${day_lower}=    Evaluate    "${day}".lower()
    Get Checkbox State    id=${day_lower}    ==    ${expected_state}

Select Country By Label
    [Arguments]    ${country}
    Select Options By    ${FORM_SELECT_COUNTRY}    label    ${country}

Verify Selected Country
    [Arguments]    ${expected_country}
    Get Selected Options    ${FORM_SELECT_COUNTRY}    label    contains    ${expected_country}

Select Colors By Labels
    [Arguments]    @{colors}
    Select Options By    ${FORM_SELECT_COLORS}    label    @{colors}

Verify Selected Colors Contain
    [Arguments]    @{expected_colors}
    ${selected}=    Get Selected Options    ${FORM_SELECT_COLORS}    label
    FOR    ${color}    IN    @{expected_colors}
        Should Contain    ${selected}    ${color}
    END

Select Animals By Labels
    [Arguments]    @{animals}
    Select Options By    ${FORM_SELECT_ANIMALS}    label    @{animals}

Verify Selected Animals Contain
    [Arguments]    @{expected_animals}
    ${selected}=    Get Selected Options    ${FORM_SELECT_ANIMALS}    label
    FOR    ${animal}    IN    @{expected_animals}
        Should Contain    ${selected}    ${animal}
    END

Enter Date Picker 1
    [Arguments]    ${date_str}
    Fill Text    ${FORM_DATE_PICKER_1}    ${date_str}
    Press Keys   ${FORM_DATE_PICKER_1}    Escape

Verify Date Picker 1 Value
    [Arguments]    ${expected_date}
    Get Text    ${FORM_DATE_PICKER_1}    ==    ${expected_date}

Select Day In Date Picker 2
    [Arguments]    ${day_number}
    Click    ${FORM_DATE_PICKER_2}
    Click    css=#ui-datepicker-div a.ui-state-default:text-is("${day_number}")

Verify Date Picker 2 Matches Format
    ${val}=    Get Text    ${FORM_DATE_PICKER_2}
    Should Match Regexp    ${val}    ^\\d{2}/\\d{2}/\\d{4}$

Set Date Range And Submit
    [Arguments]    ${start_date}    ${end_date}
    Fill Text    ${FORM_START_DATE}    ${start_date}
    Fill Text    ${FORM_END_DATE}      ${end_date}
    Click        ${FORM_DATE_SUBMIT_BTN}

Verify Date Range Result Displayed
    Wait For Elements State    ${FORM_DATE_RESULT}    visible
    ${text}=    Get Text    ${FORM_DATE_RESULT}
    Should Not Be Empty    ${text}
