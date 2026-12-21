*** Settings ***
Documentation    BDD step definitions for static, dynamic, and paginated web table scenarios.
Resource    ../pages/web_tables_page.resource

*** Keywords ***
the static BookTable should display the expected columns
    [Arguments]    @{columns}
    Verify Static BookTable Columns    @{columns}

the static BookTable should contain ${count} book rows
    Verify Static BookTable Row Count    ${count}

the book "${book}" by author "${author}" should have a price of "${price}"
    Verify Book Price In Static Table    ${book}    ${author}    ${price}

the dynamic task table should list the expected processes
    [Arguments]    @{processes}
    Verify Dynamic Table Contains Processes    @{processes}

the dynamic table summary metrics should be populated
    Verify Dynamic Table Summary Matches Cells

page 1 of the product table should display ${count} items starting with "${first_item}"
    Verify Product Table Page Row Count And First Item    ${count}    ${first_item}

the user selects the checkbox for "${product_name}" on the current page
    Select Product Checkbox By Name    ${product_name}

the user navigates to page "${page_num}" in the pagination controls
    Navigate To Product Table Page    ${page_num}

the last item displayed on the current page should be "${item_name}"
    Verify Last Product Item On Current Page    ${item_name}
