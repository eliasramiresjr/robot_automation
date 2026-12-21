*** Settings ***
Documentation    BDD step definitions for common page context, header checks, and navigation flows.
Resource    ../pages/navigation_page.resource

*** Keywords ***
the user opens the Automation Testing Practice page
    Start Test Context

the page title should contain "${expected_title}"
    Verify Page Title Contains    ${expected_title}

the main heading "${heading}" should be visible
    Verify Main Heading Text    ${heading}

the subtitle "${subtitle}" should be visible
    Verify Subtitle Text    ${subtitle}

the navigation links should be displayed
    [Arguments]    @{links}
    FOR    ${link}    IN    @{links}
        Verify Navigation Link Is Visible    ${link}
    END

the user clicks the "${link_text}" navigation link
    Click Top Navigation Link    ${link_text}

the browser should navigate to a URL containing "${fragment}"
    Verify Current URL Contains    ${fragment}

the user returns to the home page and clicks the "${link_text}" footer link
    Return To Home Page
    Click Footer Navigation Link    ${link_text}
