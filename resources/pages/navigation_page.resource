*** Settings ***
Documentation    Page Object encapsulating header, top navigation menu, and footer navigation actions and assertions.
Library     Browser
Resource    base_page.resource
Resource    ../elements/navigation_elements.resource

*** Keywords ***
Verify Page Title Contains
    [Arguments]    ${expected_text}
    Get Title    contains    ${expected_text}

Verify Main Heading Text
    [Arguments]    ${expected_heading}
    Get Text    ${NAV_HEADER_TITLE}    contains    ${expected_heading}

Verify Subtitle Text
    [Arguments]    ${expected_subtitle}
    Get Text    ${NAV_HEADER_SUBTITLE}    contains    ${expected_subtitle}

Verify Navigation Link Is Visible
    [Arguments]    ${link_text}
    Wait For Elements State    ${NAV_MENU_CONTAINER} >> a:has-text("${link_text}")    visible

Click Top Navigation Link
    [Arguments]    ${link_text}
    Click    ${NAV_MENU_CONTAINER} >> a:has-text("${link_text}")

Click Footer Navigation Link
    [Arguments]    ${link_text}
    Click    ${NAV_FOOTER_CONTAINER} >> a:has-text("${link_text}")

Return To Home Page
    Go To    ${BASE_URL}

Verify Current URL Contains
    [Arguments]    ${expected_fragment}
    Get Url    contains    ${expected_fragment}
