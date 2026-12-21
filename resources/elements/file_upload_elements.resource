*** Settings ***
Documentation    Locators for single and multiple file upload inputs, submit buttons, and status messages.

*** Variables ***
${UPLOAD_SINGLE_INPUT}      id=singleFileInput
${UPLOAD_SINGLE_BTN}        css=#singleFileForm button[type="submit"]
${UPLOAD_SINGLE_STATUS}     id=singleFileStatus
${UPLOAD_MULTI_INPUT}       id=multipleFilesInput
${UPLOAD_MULTI_BTN}         css=#multipleFilesForm button[type="submit"]
${UPLOAD_MULTI_STATUS}      id=multipleFilesStatus
