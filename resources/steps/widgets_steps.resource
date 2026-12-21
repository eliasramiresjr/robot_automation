*** Settings ***
Documentation    BDD step definitions for alerts, popups, Wikipedia search, mouse interactions, drag & drop, slider, dropdown, and SVG scenarios.
Resource    ../pages/widgets_page.resource
Resource    ../pages/alerts_popups_page.resource

*** Keywords ***
the user searches "${query}" in the Wikipedia widget
    Search Wikipedia    ${query}

search results related to "${query}" should be displayed
    Verify Wikipedia Results Contain    ${query}

the dynamic button displays "${text}"
    Verify Dynamic Button Text    ${text}

the user clicks the dynamic button
    Click Dynamic Button

the dynamic button text should change to "${text}"
    Verify Dynamic Button Text    ${text}

the user triggers and accepts the Simple Alert
    Trigger And Accept Simple Alert

the user clicks Confirmation Alert and accepts the dialog
    Trigger Confirmation Alert With Action    accept

the user clicks Confirmation Alert and dismisses the dialog
    Trigger Confirmation Alert With Action    dismiss

the page should display confirmation text containing "${text}"
    Verify Dialog Result Text Contains    ${text}

the user enters "${input_text}" in the Prompt Alert and accepts
    Trigger Prompt Alert With Input    ${input_text}

the user opens a New Tab and returns to the main tab
    Click New Tab Button And Verify New Tab Opened

the user opens Popup Windows
    Click Popup Windows Button And Verify Popup Opened

the user hovers over the Point Me button
    Hover Over Point Me Button

the hover menu should display options
    [Arguments]    @{options}
    Verify Hover Menu Options Visible    @{options}

Field1 contains "${val1}" and Field2 is empty
    Verify Field1 And Field2 Values    ${val1}    ${EMPTY}

the user double-clicks the Copy Text button
    Double Click Copy Text Button

Field2 should contain "${val}"
    Verify Field2 Value    ${val}

the user drags the element onto the drop target
    Drag Element To Target

the drop target should indicate "${text}"
    Verify Drop Target Text    ${text}

the slider range display initially shows "${amount}"
    Verify Slider Initial Amount    ${amount}

the user moves the range slider handle
    Move Slider Min Handle Right

the slider range display should update from "${initial_amount}"
    Verify Slider Amount Changed From    ${initial_amount}

the user selects "${item}" from the Scrolling DropDown
    Open Scrolling Dropdown And Select Item    ${item}

the scrolling dropdown input should display "${item}"
    Verify Scrolling Dropdown Value    ${item}

the page should display the 3 inline SVG shapes
    Verify SVG Shapes Are Visible
