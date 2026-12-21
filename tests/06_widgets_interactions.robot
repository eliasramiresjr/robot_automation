*** Settings ***
Documentation   Test suite for Wikipedia search, dynamic button, hover, double click, drag & drop, slider, scrolling dropdown, and SVG shapes.

Resource        ../resources/steps/widgets_steps.resource
Suite Setup     Start Browser Suite
Suite Teardown  Stop Browser Suite
Test Setup      Start Test Context
Test Teardown   Stop Test Context

*** Test Cases ***
Search For A Topic Using The Wikipedia Widget
    When the user searches "Selenium" in the Wikipedia widget
    Then search results related to "Selenium" should be displayed

Toggle The Dynamic Button State
    Given the dynamic button displays "START"
    When the user clicks the dynamic button
    Then the dynamic button text should change to "STOP"
    When the user clicks the dynamic button
    Then the dynamic button text should change to "START"

Reveal Dropdown Options On Mouse Hover
    When the user hovers over the Point Me button
    Then the hover menu should display options    Mobiles    Laptops

Copy Text Using Double Click
    Given Field1 contains "Hello World!" and Field2 is empty
    When the user double-clicks the Copy Text button
    Then Field2 should contain "Hello World!"

Drag And Drop An Element Onto The Target Area
    When the user drags the element onto the drop target
    Then the drop target should indicate "Dropped!"

Adjust The Price Range Slider
    Given the slider range display initially shows "$75 - $300"
    When the user moves the range slider handle
    Then the slider range display should update from "$75 - $300"

Select An Item From The Scrolling DropDown
    When the user selects "Item 50" from the Scrolling DropDown
    Then the scrolling dropdown input should display "Item 50"

Verify Inline SVG Elements Are Rendered
    Then the page should display the 3 inline SVG shapes
