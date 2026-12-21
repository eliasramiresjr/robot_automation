Feature: Automation Testing Practice Web Application
  As a QA engineer
  I want to verify all forms, tables, widgets, and browser interactions on the site
  So that every interactive feature behaves as expected

  Background:
    Given the user opens the Automation Testing Practice page at "https://testautomationpractice.blogspot.com/"
    Then the page title should contain "Automation Testing Practice"

  # ============================================================================
  # 1. Header & Navigation
  # ============================================================================

  Scenario: Verify page header and main navigation links
    Then the main heading "Automation Testing Practice" should be visible
    And the subtitle "For Selenium, Cypress & Playwright" should be visible
    And the navigation links "Home", "Udemy Courses", "Online Trainings", "Blog", and "PlaywrightPractice" should be displayed

  Scenario: Navigate to secondary pages via header and footer links
    When the user clicks the "PlaywrightPractice" navigation link
    Then the browser should navigate to a URL containing "playwrightpractice.html"
    When the user returns to the home page and clicks the "Hidden Elements & AJAX" footer link
    Then the browser should navigate to a URL containing "gui-elements-ajax-hidden.html"

  # ============================================================================
  # 2. Data Entry Form
  # ============================================================================

  Scenario: Fill out personal information and select gender
    When the user enters "Maria Silva" in the Name field
    And the user enters "maria.silva@example.com" in the Email field
    And the user enters "11999998888" in the Phone field
    And the user enters "123 Flower Street, New York" in the Address field
    And the user selects the "Female" gender radio button
    Then all personal information fields should retain their entered values
    And the "Female" gender option should be selected

  Scenario: Select and deselect days of the week checkboxes
    When the user checks the "Monday", "Wednesday", and "Friday" day checkboxes
    Then the "Monday", "Wednesday", and "Friday" checkboxes should be checked
    When the user unchecks the "Wednesday" day checkbox
    Then only the "Monday" and "Friday" checkboxes should remain checked

  Scenario: Select a country and multiple options from listboxes
    When the user selects "Brazil" from the Country dropdown
    And the user selects "Red" and "Blue" from the Colors multi-select list
    And the user selects "Cat", "Dog", and "Lion" from the Sorted List
    Then "Brazil" should be selected in the Country dropdown
    And "Red" and "Blue" should be selected in the Colors list
    And "Cat", "Dog", and "Lion" should be selected in the Sorted List

  Scenario: Select dates using Date Picker 1 and Date Picker 2
    When the user enters "12/25/2026" in Date Picker 1
    And the user selects day "15" of the current month from the Date Picker 2 calendar
    Then Date Picker 1 should display "12/25/2026"
    And Date Picker 2 should display the selected date in "dd/mm/yyyy" format

  Scenario: Calculate a date range using Date Picker 3
    When the user sets the start date to "2026-12-01" and the end date to "2026-12-10" in Date Picker 3
    And the user clicks the Date Picker 3 Submit button
    Then the page should display the calculated date range result

  # ============================================================================
  # 3. File Upload
  # ============================================================================

  Scenario: Upload a single file
    When the user attaches a valid file to the single file upload input
    And the user clicks the "Upload Single File" button
    Then the page should confirm the single file upload

  Scenario: Upload multiple files
    When the user attaches two or more valid files to the multiple files upload input
    And the user clicks the "Upload Multiple Files" button
    Then the page should confirm that multiple files were uploaded

  # ============================================================================
  # 4. Web Tables (Static, Dynamic, and Pagination)
  # ============================================================================

  Scenario: Verify static BookTable structure and content
    Then the static BookTable should display the columns "BookName", "Author", "Subject", and "Price"
    And the static BookTable should contain 6 book rows
    And the book "Master In Selenium" by author "Mukesh" should have a price of "3000"

  Scenario: Verify dynamic web table processes and summary metrics
    Then the dynamic task table should list the processes "Firefox", "Chrome", "System", and "Internet Explorer"
    And the summary metrics below the table for Chrome CPU load, Firefox memory size, Chrome network speed, and Firefox disk space should match the corresponding table cells

  Scenario: Navigate through paginated product table and select items
    Then page 1 of the product table should display 5 items starting with "Smartphone"
    When the user selects the checkbox for "Laptop" on page 1
    And the user clicks page "2" in the pagination controls
    Then page 2 of the product table should display items starting with "Bluetooth Speaker"
    When the user navigates to page "4" in the pagination controls
    Then the last item displayed on page 4 should be "Wireless Mouse 20"

  # ============================================================================
  # 5. Sidebar Widgets: Wikipedia Search & Dynamic Button
  # ============================================================================

  Scenario: Search for a topic using the Wikipedia widget
    When the user types "Selenium" into the Wikipedia search input
    And the user clicks the Wikipedia search button
    Then search results related to "Selenium" should be displayed

  Scenario: Toggle the Dynamic Button state
    Given the dynamic button displays "START"
    When the user clicks the dynamic button
    Then the dynamic button text should change to "STOP"
    When the user clicks the dynamic button again
    Then the dynamic button text should revert to "START"

  # ============================================================================
  # 6. Alerts, New Tab, and Popup Windows
  # ============================================================================

  Scenario: Handle a Simple Alert
    When the user clicks the "Simple Alert" button
    Then a browser alert should appear and be accepted successfully

  Scenario: Accept and dismiss a Confirmation Alert
    When the user clicks the "Confirmation Alert" button and accepts the dialog
    Then the page should display a confirmation message indicating "OK" was pressed
    When the user clicks the "Confirmation Alert" button and dismisses the dialog
    Then the page should display a confirmation message indicating "Cancel" was pressed

  Scenario: Enter text into a Prompt Alert
    When the user clicks the "Prompt Alert" button, enters "QA Tester", and accepts the prompt
    Then the page should display a greeting message containing "QA Tester"

  Scenario: Open a new browser tab and popup windows
    When the user clicks the "New Tab" button
    Then a new browser tab should be opened
    When the user switches back to the main tab and clicks the "Popup Windows" button
    Then one or more popup windows should be opened

  # ============================================================================
  # 7. Mouse Interactions, Drag and Drop, Slider, Scrolling Dropdown & SVG
  # ============================================================================

  Scenario: Reveal dropdown options on mouse hover
    When the user hovers over the "Point Me" button
    Then the hover menu should display the options "Mobiles" and "Laptops"

  Scenario: Copy text using double click
    Given Field1 contains "Hello World!" and Field2 is empty
    When the user double-clicks the "Copy Text" button
    Then Field2 should contain "Hello World!"

  Scenario: Drag and drop an element onto the target area
    When the user drags the "Drag me to my target" element onto the "Drop here" target
    Then the drop target should indicate that the element was dropped successfully

  Scenario: Adjust the price range slider
    Given the slider range display initially shows "$75 - $300"
    When the user moves the range slider handles
    Then the slider range display value should update dynamically

  Scenario: Select an item from the Scrolling DropDown
    When the user clicks the "Select an item" scrolling dropdown input
    And the user scrolls through the list and selects "Item 50"
    Then the scrolling dropdown input should display "Item 50"

  Scenario: Verify inline SVG elements are rendered
    Then the page should display 3 SVG shapes: a red circle, a green rectangle, and a blue polygon

  # ============================================================================
  # 8. Labels, External Links, and Broken Links
  # ============================================================================

  Scenario: Verify mobile labels and laptop external links
    Then the Mobile Labels section should display "Samsung", "Real Me", and "Moto"
    And the Laptop Links section should contain links for "Apple", "Lenovo", and "Dell" pointing to their respective official domains

  Scenario Outline: Verify HTTP status codes for Broken Links
    When the user checks the target URL of the broken link "<link_text>"
    Then the HTTP response status code should be "<status_code>"

    Examples:
      | link_text     | status_code |
      | Errorcode 400 | 400         |
      | Errorcode 401 | 401         |
      | Errorcode 403 | 403         |
      | Errorcode 404 | 404         |
      | Errorcode 408 | 408         |
      | Errorcode 500 | 500         |
      | Errorcode 502 | 502         |
      | Errorcode 503 | 503         |

  # ============================================================================
  # 9. Footer: Multi-Section Form, Shadow DOM & Visitors Counter
  # ============================================================================

  Scenario: Submit all three footer form sections
    When the user enters "Input 1" in Section 1 and clicks Submit
    And the user enters "Input 2" in Section 2 and clicks Submit
    And the user enters "Input 3" in Section 3 and clicks Submit
    Then all three footer sections should submit without errors

  Scenario: Interact with elements inside the Shadow DOM and nested Shadow DOM
    Then the text "Mobiles" should be accessible inside the root Shadow DOM
    And the text "Laptops" should be accessible inside the nested Shadow DOM
    When the user enters text into the Shadow DOM input and checks the Shadow DOM checkbox
    Then the Shadow DOM text input should retain the entered text and the checkbox should be checked

  Scenario: Verify the Visitors counter widget
    Then the Visitors widget should display the visitor count and embedded chart
