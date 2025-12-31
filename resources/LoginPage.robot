*** Settings ***
Documentation    Login Page Keywords
Library          SeleniumLibrary

*** Variables ***
${BASE_URL}             https://the-internet.herokuapp.com
${LOGIN_URL}            ${BASE_URL}/login
${USERNAME_INPUT}       id:username
${PASSWORD_INPUT}       id:password
${LOGIN_BUTTON}         css:button[type="submit"]
${FLASH_MESSAGE}        id:flash
${LOGOUT_BUTTON}        css:a[href="/logout"]
${PAGE_HEADER}          css:h2

*** Keywords ***
Open Login Page
    [Documentation]    Navigate to the login page
    Go To    ${LOGIN_URL}
    Wait Until Page Contains Element    ${USERNAME_INPUT}    timeout=10s
    Log    Opened login page: ${LOGIN_URL}

Enter Username
    [Documentation]    Enter username into the input field
    [Arguments]    ${username}
    Wait Until Element Is Visible    ${USERNAME_INPUT}    timeout=10s
    Input Text    ${USERNAME_INPUT}    ${username}
    Log    Entered username: ${username}

Enter Password
    [Documentation]    Enter password into the input field
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${PASSWORD_INPUT}    timeout=10s
    Input Password    ${PASSWORD_INPUT}    ${password}
    Log    Entered password

Click Login Button
    [Documentation]    Click the login button
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    timeout=10s
    Click Button    ${LOGIN_BUTTON}
    Log    Clicked login button

Perform Login
    [Documentation]    Complete login process with username and password
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button
    Sleep    1s
    Log    Login attempted with username: ${username}

Get Flash Message
    [Documentation]    Get the text of the flash message
    Wait Until Element Is Visible    ${FLASH_MESSAGE}    timeout=10s
    ${message}=    Get Text    ${FLASH_MESSAGE}
    ${clean_message}=    Replace String    ${message}    ×    ${EMPTY}
    ${clean_message}=    Strip String    ${clean_message}
    Log    Flash message: ${clean_message}
    [Return]    ${clean_message}

Verify Login Successful
    [Documentation]    Verify that login was successful
    Location Should Contain    /secure
    Element Should Be Visible    ${LOGOUT_BUTTON}
    Log    Login successful - redirected to secure area

Verify Still On Login Page
    [Documentation]    Verify that user is still on login page
    Location Should Contain    /login
    Log    Still on login page (login failed as expected)

Verify Flash Message Contains
    [Documentation]    Verify flash message contains specific text
    [Arguments]    ${expected_text}
    ${message}=    Get Flash Message
    Should Contain    ${message}    ${expected_text}
    Log    Flash message contains: ${expected_text}

Click Logout
    [Documentation]    Click the logout button
    Wait Until Element Is Visible    ${LOGOUT_BUTTON}    timeout=10s
    Click Element    ${LOGOUT_BUTTON}
    Sleep    1s
    Log    Clicked logout button

Verify Login Page Elements
    [Documentation]    Verify all login page elements are visible
    Element Should Be Visible    ${USERNAME_INPUT}
    Element Should Be Visible    ${PASSWORD_INPUT}
    Element Should Be Visible    ${LOGIN_BUTTON}
    Element Text Should Be    ${PAGE_HEADER}    Login Page
    Log    All login page elements are visible

Verify Logout Button Visible
    [Documentation]    Verify logout button is visible
    Element Should Be Visible    ${LOGOUT_BUTTON}
    Log    Logout button is visible
