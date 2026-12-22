*** Settings ***
Documentation    Page Object encapsulating sidebar widgets: Wikipedia search, dynamic button, hover, double click, drag & drop, slider, scrolling dropdown, and SVG shapes.
Library     Browser
Resource    base_page.resource
Resource    ../elements/widgets_elements.resource

*** Keywords ***
Search Wikipedia
    [Arguments]    ${query}
    Fill Text    ${WIKI_SEARCH_INPUT}    ${query}
    Click        ${WIKI_SEARCH_BTN}

Verify Wikipedia Results Contain
    [Arguments]    ${expected_text}
    Wait For Elements State    ${WIKI_RESULTS} >> a >> nth=0    visible
    Get Text    ${WIKI_RESULTS}    contains    ${expected_text}

Verify Dynamic Button Text
    [Arguments]    ${expected_text}
    Get Text    ${DYNAMIC_BTN}    ==    ${expected_text}

Click Dynamic Button
    Click    ${DYNAMIC_BTN}

Hover Over Point Me Button
    Hover    ${HOVER_BTN}

Verify Hover Menu Options Visible
    [Arguments]    @{options}
    Wait For Elements State    ${HOVER_MENU}    visible
    FOR    ${opt}    IN    @{options}
        Wait For Elements State    ${HOVER_MENU} >> a:text-is("${opt}")    visible
    END

Verify Field1 And Field2 Values
    [Arguments]    ${expected_field1}    ${expected_field2}
    Get Text    ${FIELD1_INPUT}    ==    ${expected_field1}
    Get Text    ${FIELD2_INPUT}    ==    ${expected_field2}

Double Click Copy Text Button
    Click With Options    ${COPY_TEXT_BTN}    clickCount=2

Verify Field2 Value
    [Arguments]    ${expected_value}
    Get Text    ${FIELD2_INPUT}    ==    ${expected_value}

Drag Element To Target
    Scroll To Element    ${DRAG_SOURCE}
    Scroll To Element    ${DROP_TARGET}
    ${src}=    Get BoundingBox    ${DRAG_SOURCE}
    ${dst}=    Get BoundingBox    ${DROP_TARGET}
    ${src_x}=    Evaluate    ${src}[x] + ${src}[width] / 2
    ${src_y}=    Evaluate    ${src}[y] + ${src}[height] / 2
    ${dst_x}=    Evaluate    ${dst}[x] + ${dst}[width] / 2
    ${dst_y}=    Evaluate    ${dst}[y] + ${dst}[height] / 2
    Mouse Move    ${src_x}    ${src_y}
    Mouse Button    down
    Mouse Move    ${dst_x}    ${dst_y}    steps=10
    Mouse Button    up

Verify Drop Target Text
    [Arguments]    ${expected_text}
    Get Text    ${DROP_TARGET}    contains    ${expected_text}

Verify Slider Initial Amount
    [Arguments]    ${expected_amount}
    Get Text    ${SLIDER_AMOUNT}    ==    ${expected_amount}

Move Slider Min Handle Right
    Scroll To Element    ${SLIDER_HANDLE_MIN}
    ${box}=    Get BoundingBox    ${SLIDER_HANDLE_MIN}
    ${start_x}=    Evaluate    ${box}[x] + ${box}[width] / 2
    ${start_y}=    Evaluate    ${box}[y] + ${box}[height] / 2
    Mouse Move    ${start_x}    ${start_y}
    Mouse Button    down
    Mouse Move    ${start_x + 40}    ${start_y}    steps=10
    Mouse Button    up

Verify Slider Amount Changed From
    [Arguments]    ${initial_amount}
    ${current}=    Get Text    ${SLIDER_AMOUNT}
    Should Not Be Equal    ${current}    ${initial_amount}

Open Scrolling Dropdown And Select Item
    [Arguments]    ${item_text}
    Click    ${SCROLL_COMBO_INPUT}
    Wait For Elements State    ${SCROLL_DROPDOWN}    visible
    ${option}=    Set Variable    ${SCROLL_DROPDOWN} >> div.option:text-is("${item_text}")
    Scroll To Element    ${option}
    Click    ${option}

Verify Scrolling Dropdown Value
    [Arguments]    ${expected_item}
    Get Text    ${SCROLL_COMBO_INPUT}    ==    ${expected_item}

Verify SVG Shapes Are Visible
    Wait For Elements State    ${SVG_CIRCLE}     visible
    Wait For Elements State    ${SVG_RECT}       visible
    Wait For Elements State    ${SVG_POLYGON}    visible
