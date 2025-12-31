*** Settings ***
Documentation    Login Functionality Tests
...              This test suite verifies the login functionality of The Internet application
Resource         ../resources/Common.robot
Resource         ../resources/LoginPage.robot
Suite Setup      Suite Setup
Suite Teardown   Suite Teardown
Test Setup       Test Setup
Test Teardown    Test Teardown
Test Tags        smoke    regression

*** Variables ***
${VALID_USERNAME}       tomsmith
${VALID_PASSWORD}       SuperSecretPassword!
${INVALID_USERNAME}     invaliduser
${INVALID_PASSWORD}     wrongpassword

*** Test Cases ***
TC-01: Verify Login Page Elements
    [Documentation]    Verify all elements on login page are visible
    [Tags]    smoke    ui-validation
    Log    🧪 TC-01: Verify Login Page Elements
    
    Open Login Page
    Verify Login Page Elements
    
    Log    ✅ TC-01 Passed

TC-02: Login With Valid Credentials
    [Documentation]    Verify successful login with valid username and password
    [Tags]    smoke    positive
    Log    🧪 TC-02: Login With Valid Credentials
    
    Open Login Page
    Perform Login    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Login Successful
    Verify Logout Button Visible
    Verify Flash Message Contains    You logged into a secure area
    
    Log    ✅ TC-02 Passed

TC-03: Login With Invalid Username
    [Documentation]    Verify login fails with invalid username
    [Tags]    smoke    negative
    Log    🧪 TC-03: Login With Invalid Username
    
    Open Login Page
    Perform Login    ${INVALID_USERNAME}    ${VALID_PASSWORD}
    Verify Still On Login Page
    Verify Flash Message Contains    Your username is invalid
    
    Log    ✅ TC-03 Passed

TC-04: Login With Invalid Password
    [Documentation]    Verify login fails with invalid password
    [Tags]    regression    negative
    Log    🧪 TC-04: Login With Invalid Password
    
    Open Login Page
    Perform Login    ${VALID_USERNAME}    ${INVALID_PASSWORD}
    Verify Still On Login Page
    Verify Flash Message Contains    Your password is invalid
    
    Log    ✅ TC-04 Passed

TC-05: Login With Empty Credentials
    [Documentation]    Verify login fails with empty credentials
    [Tags]    smoke    validation
    Log    🧪 TC-05: Login With Empty Credentials
    
    Open Login Page
    Click Login Button
    Verify Still On Login Page
    Verify Flash Message Contains    Your username is invalid
    
    Log    ✅ TC-05 Passed

TC-06: Logout Functionality
    [Documentation]    Verify successful logout after login
    [Tags]    regression    positive
    Log    🧪 TC-06: Logout Functionality
    
    Open Login Page
    Perform Login    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Login Successful
    Click Logout
    Verify Still On Login Page
    Verify Flash Message Contains    You logged out
    
    Log    ✅ TC-06 Passed
