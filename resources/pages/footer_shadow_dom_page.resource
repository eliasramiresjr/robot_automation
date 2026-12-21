*** Settings ***
Documentation    Page Object encapsulating footer multi-section forms, Shadow DOM / nested Shadow DOM interactions, and the visitors counter widget.
Library     Browser
Resource    base_page.resource
Resource    ../elements/footer_shadow_dom_elements.resource

*** Keywords ***
Submit Footer Form Section
    [Arguments]    ${section_num}    ${text}
    Fill Text    id=input${section_num}    ${text}
    Click        id=btn${section_num}

Verify Root Shadow DOM Text
    [Arguments]    ${expected_text}
    Get Text    ${SHADOW_ROOT_TEXT}    contains    ${expected_text}

Verify Nested Shadow DOM Text
    [Arguments]    ${expected_text}
    Get Text    ${SHADOW_NESTED_TEXT}    contains    ${expected_text}

Interact With Shadow DOM Input And Checkbox
    [Arguments]    ${text}
    Fill Text         ${SHADOW_INPUT_TEXT}    ${text}
    Check Checkbox    ${SHADOW_CHECKBOX}

Verify Shadow DOM Input And Checkbox State
    [Arguments]    ${expected_text}
    Get Text              ${SHADOW_INPUT_TEXT}    ==    ${expected_text}
    Get Checkbox State    ${SHADOW_CHECKBOX}      ==    ${True}

Verify Visitors Widget Is Visible
    Wait For Elements State    ${VISITORS_WIDGET}    visible
    ${text}=    Get Text    ${VISITORS_WIDGET}
    Should Not Be Empty    ${text}
