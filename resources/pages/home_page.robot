*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot

*** Variables ***
${HOME_TITLE}             Example Domain
${WELCOME_MESSAGE}        css:.welcome-message
${LOGOUT_BUTTON}          id:logout

*** Keywords ***
Verify Home Page Loaded
    [Documentation]    Verify home page has loaded successfully
    Verify Page Title    ${HOME_TITLE}
    Wait Until Page Contains Element    ${WELCOME_MESSAGE}

Verify Welcome Message
    [Documentation]    Verify welcome message is displayed
    [Arguments]    ${username}
    ${expected_message}=    Set Variable    Welcome, ${username}
    Verify Element Text    ${WELCOME_MESSAGE}    ${expected_message}

Click Logout
    [Documentation]    Click logout button
    Wait And Click Element    ${LOGOUT_BUTTON}
