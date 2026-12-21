*** Settings ***
Documentation    Locators for footer multi-section forms, Shadow DOM / nested Shadow DOM elements, and the visitors counter widget.

*** Variables ***
${SECTION1_INPUT}           id=input1
${SECTION1_BTN}             id=btn1
${SECTION2_INPUT}           id=input2
${SECTION2_BTN}             id=btn2
${SECTION3_INPUT}           id=input3
${SECTION3_BTN}             id=btn3
${SHADOW_ROOT_TEXT}         css=#shadow_host >> #shadow_content
${SHADOW_NESTED_TEXT}       css=#shadow_host >> #nested_shadow_host >> #nested_shadow_content
${SHADOW_INPUT_TEXT}        css=#shadow_host >> input[type="text"]
${SHADOW_CHECKBOX}          css=#shadow_host >> input[type="checkbox"]
${VISITORS_WIDGET}          id=Stats1
