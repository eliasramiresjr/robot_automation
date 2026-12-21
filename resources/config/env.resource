*** Settings ***
Documentation    Environment configuration variables (base URL, browser engine, headless mode, timeouts, and results directory).

*** Variables ***
${HEADLESS}         ${False}
${BASE_URL}         https://testautomationpractice.blogspot.com/
${BROWSER}          chromium
${DEFAULT_TIMEOUT}  15s
${RESULTS_DIR}      ${EXECDIR}/results
