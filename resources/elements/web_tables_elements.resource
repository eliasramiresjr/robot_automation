*** Settings ***
Documentation    Locators for the static BookTable, dynamic task table, and paginated product table.

*** Variables ***
${STATIC_TABLE}             css=table[name="BookTable"]
${DYNAMIC_TABLE}            id=taskTable
${PAGINATION_TABLE}         id=productTable
${PAGINATION_CONTROLS}      id=pagination
