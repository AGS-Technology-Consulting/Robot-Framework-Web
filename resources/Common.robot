*** Settings ***
Documentation    Common Keywords for all tests
Library          SeleniumLibrary
Library          DateTime
Library          String
Library          OperatingSystem
Library          ${CURDIR}/../libraries/APIHelper.py

*** Variables ***
${BASE_URL}              https://the-internet.herokuapp.com
${BROWSER}               chrome
${HEADLESS}              ${TRUE}
${VALID_USERNAME}        tomsmith
${VALID_PASSWORD}        SuperSecretPassword!
${INVALID_USERNAME}      invaliduser
${INVALID_PASSWORD}      wrongpassword
${IMPLICIT_WAIT}         10
${EXPLICIT_WAIT}         30
${SCREENSHOT_DIR}        screenshots

*** Keywords ***
Suite Setup
    [Documentation]    Setup before all tests in a suite
    ${current_date}=    Get Current Date    result_format=%Y-%m-%d
    ${current_time}=    Get Current Date    result_format=%H:%M:%S
    Log    ═══════════════════════════════════════════════════════════
    Log    🎯 Robot Framework Starting
    Log    ═══════════════════════════════════════════════════════════
    Log    📅 Date: ${current_date} ${current_time}
    Log    💻 Browser: ${BROWSER}
    Log    🎭 Headless: ${HEADLESS}
    Log    ═══════════════════════════════════════════════════════════
    Before All Tests

Suite Teardown
    [Documentation]    Teardown after all tests in a suite
    Log    ═══════════════════════════════════════════════════════════
    Log    🏁 Robot Framework Tests Completed
    Log    ═══════════════════════════════════════════════════════════
    After All Tests

Test Setup
    [Documentation]    Setup before each test
    Mark Test Start
    Open Browser With Config

Test Teardown
    [Documentation]    Teardown after each test
    ${test_name}=    Set Variable    ${TEST NAME}
    ${test_status}=    Set Variable    ${TEST STATUS}
    ${test_message}=    Set Variable    ${TEST MESSAGE}
    
    Run Keyword If    '${test_status}' == 'FAIL'    Capture Failure Screenshot    ${test_name}
    
    ${status}=    Set Variable If    '${test_status}' == 'PASS'    PASSED    FAILED
    ${error}=    Set Variable If    '${test_status}' == 'FAIL'    ${test_message}    ${None}
    
    After Each Test    ${test_name}    ${status}    ${error}
    
    Close All Browsers

Open Browser With Config
    [Documentation]    Open browser with configuration settings
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    
    # Set arguments as variables first to avoid parsing issues
    ${headless_arg}=    Set Variable    --headless=new
    ${no_sandbox}=    Set Variable    --no-sandbox
    ${disable_shm}=    Set Variable    --disable-dev-shm-usage
    ${disable_gpu}=    Set Variable    --disable-gpu
    ${window_size}=    Set Variable    --window-size=1920,1080
    
    # Add Chrome arguments
    Run Keyword If    ${HEADLESS}    Call Method    ${chrome_options}    add_argument    ${headless_arg}
    Call Method    ${chrome_options}    add_argument    ${no_sandbox}
    Call Method    ${chrome_options}    add_argument    ${disable_shm}
    Call Method    ${chrome_options}    add_argument    ${disable_gpu}
    Call Method    ${chrome_options}    add_argument    ${window_size}
    
    Open Browser    about:blank    ${BROWSER}    options=${chrome_options}
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}
    Set Selenium Timeout    ${EXPLICIT_WAIT}
    Set Selenium Speed    0.5s
    
    Log    ✅ Browser opened successfully

Capture Failure Screenshot
    [Documentation]    Capture screenshot on test failure
    [Arguments]    ${test_name}
    ${timestamp}=    Get Time    epoch
    ${clean_name}=    Replace String    ${test_name}    ${SPACE}    -
    ${filename}=    Set Variable    ${SCREENSHOT_DIR}/${timestamp}-${clean_name}.png
    Create Directory    ${SCREENSHOT_DIR}
    Capture Page Screenshot    ${filename}
    Log    📸 Screenshot saved: ${filename}
