*** Settings ***
Documentation    Locators for sidebar widgets including Wikipedia search, dynamic button, hover, double click, drag & drop, slider, scrolling dropdown, and SVG shapes.

*** Variables ***
${WIKI_SEARCH_INPUT}        id=Wikipedia1_wikipedia-search-input
${WIKI_SEARCH_BTN}          css=.wikipedia-search-button
${WIKI_RESULTS}             id=Wikipedia1_wikipedia-search-results
${DYNAMIC_BTN}              css=button[name="start"], button[name="stop"]
${HOVER_BTN}                css=.dropbtn
${HOVER_MENU}               css=.dropdown-content
${FIELD1_INPUT}             id=field1
${FIELD2_INPUT}             id=field2
${COPY_TEXT_BTN}            css=button[ondblclick="myFunction1()"]
${DRAG_SOURCE}              id=draggable
${DROP_TARGET}              id=droppable
${SLIDER_AMOUNT}            id=amount
${SLIDER_HANDLE_MIN}        css=#slider-range span.ui-slider-handle:nth-of-type(1)
${SCROLL_COMBO_INPUT}       id=comboBox
${SCROLL_DROPDOWN}          id=dropdown
${SVG_CIRCLE}               css=#HTML14 svg circle
${SVG_RECT}                 css=#HTML14 svg rect
${SVG_POLYGON}              css=#HTML14 svg polygon
