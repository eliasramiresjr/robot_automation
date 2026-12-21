*** Settings ***
Documentation    Page Object encapsulating single and multiple file upload actions and status validations.
Library     Browser
Resource    base_page.resource
Resource    ../elements/file_upload_elements.resource

*** Keywords ***
Attach Single File
    [Arguments]    ${file_path}
    Upload File By Selector    ${UPLOAD_SINGLE_INPUT}    ${file_path}

Submit Single File Upload
    Click    ${UPLOAD_SINGLE_BTN}

Verify Single File Upload Confirmed
    Wait For Elements State    ${UPLOAD_SINGLE_STATUS}    visible
    ${status}=    Get Text    ${UPLOAD_SINGLE_STATUS}
    Should Not Be Empty    ${status}

Attach Multiple Files
    [Arguments]    @{file_paths}
    Upload File By Selector    ${UPLOAD_MULTI_INPUT}    @{file_paths}

Submit Multiple Files Upload
    Click    ${UPLOAD_MULTI_BTN}

Verify Multiple Files Upload Confirmed
    Wait For Elements State    ${UPLOAD_MULTI_STATUS}    visible
    ${status}=    Get Text    ${UPLOAD_MULTI_STATUS}
    Should Not Be Empty    ${status}
