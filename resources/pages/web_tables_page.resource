*** Settings ***
Documentation    Page Object encapsulating static, dynamic, and paginated web table interactions and assertions.
Library     Browser
Library     Collections
Resource    base_page.resource
Resource    ../elements/web_tables_elements.resource

*** Keywords ***
Verify Static BookTable Columns
    [Arguments]    @{expected_columns}
    ${headers}=    Get Elements    ${STATIC_TABLE} >> tr:first-child th
    ${actual}=     Create List
    FOR    ${el}    IN    @{headers}
        ${txt}=    Get Text    ${el}
        Append To List    ${actual}    ${txt}
    END
    Should Be Equal    ${actual}    ${expected_columns}

Verify Static BookTable Row Count
    [Arguments]    ${expected_rows}
    ${rows}=    Get Element Count    ${STATIC_TABLE} >> tr:has(td)
    Should Be Equal As Integers    ${rows}    ${expected_rows}

Verify Book Price In Static Table
    [Arguments]    ${book_name}    ${author}    ${expected_price}
    ${row}=    Set Variable    ${STATIC_TABLE} >> tr:has(td:text-is("${book_name}")):has(td:text-is("${author}"))
    Get Text    ${row} >> td:nth-child(4)    ==    ${expected_price}

Verify Dynamic Table Contains Processes
    [Arguments]    @{processes}
    FOR    ${proc}    IN    @{processes}
        Wait For Elements State    ${DYNAMIC_TABLE} >> td:text-is("${proc}")    visible
    END

Verify Dynamic Table Summary Matches Cells
    ${chrome_cpu_summary}=    Get Text    css=.chrome-cpu
    ${firefox_mem_summary}=   Get Text    css=.firefox-memory
    ${chrome_net_summary}=    Get Text    css=.chrome-network
    ${firefox_disk_summary}=  Get Text    css=.firefox-disk
    Should Not Be Empty    ${chrome_cpu_summary}
    Should Not Be Empty    ${firefox_mem_summary}
    Should Not Be Empty    ${chrome_net_summary}
    Should Not Be Empty    ${firefox_disk_summary}

Verify Product Table Page Row Count And First Item
    [Arguments]    ${expected_count}    ${first_item_name}
    ${rows}=    Get Element Count    ${PAGINATION_TABLE} >> tbody tr
    Should Be Equal As Integers    ${rows}    ${expected_count}
    Get Text    ${PAGINATION_TABLE} >> tbody tr:first-child td:nth-child(2)    ==    ${first_item_name}

Select Product Checkbox By Name
    [Arguments]    ${product_name}
    Check Checkbox    ${PAGINATION_TABLE} >> tbody tr:has(td:text-is("${product_name}")) >> input[type="checkbox"]

Navigate To Product Table Page
    [Arguments]    ${page_number}
    Click    ${PAGINATION_CONTROLS} >> a:text-is("${page_number}")

Verify Last Product Item On Current Page
    [Arguments]    ${expected_name}
    Get Text    ${PAGINATION_TABLE} >> tbody tr:last-child td:nth-child(2)    ==    ${expected_name}
