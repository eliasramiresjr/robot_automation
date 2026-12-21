*** Settings ***
Documentation    Locators for browser alert buttons, dialog output text, new tab, and popup window triggers.

*** Variables ***
${ALERT_SIMPLE_BTN}         id=alertBtn
${ALERT_CONFIRM_BTN}        id=confirmBtn
${ALERT_PROMPT_BTN}         id=promptBtn
${ALERT_DEMO_TEXT}          id=demo
${NEW_TAB_BTN}              css=button[onclick="myFunction()"]
${POPUP_BTN}                id=PopUp
