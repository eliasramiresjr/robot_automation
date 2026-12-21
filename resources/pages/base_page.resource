*** Settings ***
Documentation    Base Page Object managing browser lifecycle, isolated test contexts, timeouts, and failure screenshots.
Library     Browser
Resource    ../config/env.resource

*** Keywords ***
Start Browser Suite
    Set Browser Timeout    ${DEFAULT_TIMEOUT}
    New Browser    browser=${BROWSER}    headless=${HEADLESS}

Stop Browser Suite
    Close Browser    ALL

Start Test Context
    New Context    viewport={'width': 1440, 'height': 900}
    New Page       ${BASE_URL}
    Register Keyword To Run On Failure    Take Screenshot

Stop Test Context
    Close Context    CURRENT
