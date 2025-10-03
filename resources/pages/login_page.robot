*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot

*** Variables ***
${LOGIN_URL}              /login
${USERNAME_FIELD}         id:username
${PASSWORD_FIELD}         id:password
${LOGIN_BUTTON}           id:login-button
${ERROR_MESSAGE}          css:.error-message
${SUCCESS_MESSAGE}        css:.success-message

*** Keywords ***
Navigate To Login Page
    [Documentation]    Navigate to the login page
    ${BASE_URL}=    Get Base Url
    Go To    ${BASE_URL}${LOGIN_URL}
    Wait Until Page Contains Element    ${USERNAME_FIELD}

Enter Username
    [Documentation]    Enter username in the login form
    [Arguments]    ${username}
    Wait And Input Text    ${USERNAME_FIELD}    ${username}

Enter Password
    [Documentation]    Enter password in the login form
    [Arguments]    ${password}
    Wait And Input Text    ${PASSWORD_FIELD}    ${password}

Click Login Button
    [Documentation]    Click the login button
    Wait And Click Element    ${LOGIN_BUTTON}

Login With Credentials
    [Documentation]    Complete login flow with given credentials
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button

Verify Login Success
    [Documentation]    Verify successful login
    Wait Until Element Is Visible    ${SUCCESS_MESSAGE}
    Element Should Be Visible    ${SUCCESS_MESSAGE}

Verify Login Error
    [Documentation]    Verify login error message is displayed
    [Arguments]    ${expected_error}
    Wait Until Element Is Visible    ${ERROR_MESSAGE}
    Verify Element Text    ${ERROR_MESSAGE}    ${expected_error}
