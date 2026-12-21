*** Settings ***
Documentation    Page Object encapsulating mobile labels, laptop external links, and HTTP status checks for broken links.
Library     Browser
Library     RequestsLibrary
Resource    base_page.resource
Resource    ../elements/links_labels_elements.resource

*** Keywords ***
Verify Mobile Labels Visible
    Wait For Elements State    ${MOBILE_SAMSUNG}    visible
    Wait For Elements State    ${MOBILE_REALME}     visible
    Wait For Elements State    ${MOBILE_MOTO}       visible

Verify Laptop Links Point To Official Domains
    Get Attribute    ${LAPTOP_APPLE}     href    contains    apple.com
    Get Attribute    ${LAPTOP_LENOVO}    href    contains    lenovo.com
    Get Attribute    ${LAPTOP_DELL}      href    contains    dell.com

Verify Broken Link HTTP Status
    [Arguments]    ${link_text}    ${expected_status}
    ${href}=    Get Attribute    ${BROKEN_LINKS_CONTAINER} >> a:text-is("${link_text}")    href
    ${resp}=    GET    ${href}    expected_status=anything
    Should Be Equal As Integers    ${resp.status_code}    ${expected_status}
