*** Settings ***
Documentation    Page Object encapsulating browser alerts, confirmation/prompt dialogs, new tab, and popup window handling.
Library     Browser
Resource    base_page.resource
Resource    ../elements/alerts_popups_elements.resource

*** Keywords ***
Trigger And Accept Simple Alert
    Handle Future Dialogs    action=accept
    Click    ${ALERT_SIMPLE_BTN}

Trigger Confirmation Alert With Action
    [Arguments]    ${action}
    Handle Future Dialogs    action=${action}
    Click    ${ALERT_CONFIRM_BTN}

Verify Dialog Result Text Contains
    [Arguments]    ${expected_text}
    Wait For Elements State    ${ALERT_DEMO_TEXT}    visible
    Get Text    ${ALERT_DEMO_TEXT}    contains    ${expected_text}

Trigger Prompt Alert With Input
    [Arguments]    ${input_text}
    Handle Future Dialogs    action=accept    prompt_input=${input_text}
    Click    ${ALERT_PROMPT_BTN}

Click New Tab Button And Verify New Tab Opened
    ${main_ids}=    Get Page Ids
    Click    ${NEW_TAB_BTN}
    ${new_page}=    Switch Page    NEW
    Should Not Be Empty    ${new_page}
    Close Page    CURRENT
    Switch Page    ${main_ids}[0]

Click Popup Windows Button And Verify Popup Opened
    ${main_ids}=    Get Page Ids
    Click    ${POPUP_BTN}
    ${popup_id}=    Switch Page    NEW
    Should Not Be Empty    ${popup_id}
    Switch Page    ${main_ids}[0]
