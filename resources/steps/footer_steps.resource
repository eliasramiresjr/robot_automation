*** Settings ***
Documentation    BDD step definitions for mobile labels, laptop/broken links, footer form sections, Shadow DOM, and visitors counter scenarios.
Resource    ../pages/links_labels_page.resource
Resource    ../pages/footer_shadow_dom_page.resource

*** Keywords ***
the Mobile Labels section should display all brands
    Verify Mobile Labels Visible

the Laptop Links section should point to their official domains
    Verify Laptop Links Point To Official Domains

the broken link "${link_text}" should return HTTP status "${status_code}"
    Verify Broken Link HTTP Status    ${link_text}    ${status_code}

the user submits footer section ${section_num} with "${text}"
    Submit Footer Form Section    ${section_num}    ${text}

the text "${text}" should be accessible inside the root Shadow DOM
    Verify Root Shadow DOM Text    ${text}

the text "${text}" should be accessible inside the nested Shadow DOM
    Verify Nested Shadow DOM Text    ${text}

the user interacts with the Shadow DOM input "${text}" and checkbox
    Interact With Shadow DOM Input And Checkbox    ${text}

the Shadow DOM input should contain "${text}" and the checkbox should be checked
    Verify Shadow DOM Input And Checkbox State    ${text}

the Visitors widget should display the visitor count
    Verify Visitors Widget Is Visible
