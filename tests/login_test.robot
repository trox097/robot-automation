*** Settings ***
Documentation     Login functionality test suite
Resource          ../resources/common.robot
Resource          ../resources/pages/login_page.robot
Resource          ../resources/pages/home_page.robot
Test Setup        Open Test Browser
Test Teardown     Close Test Browser

*** Test Cases ***
Successful Login With Valid Credentials
    [Documentation]    Test successful login with valid credentials
    [Tags]    login    positive
    Navigate To Login Page
    ${USERNAME}=    Get Username
    ${PASSWORD}=    Get Password
    Login With Credentials    ${USERNAME}    ${PASSWORD}
    Verify Login Success
    Verify Home Page Loaded

Failed Login With Invalid Credentials
    [Documentation]    Test login fails with invalid credentials
    [Tags]    login    negative
    Navigate To Login Page
    Login With Credentials    invalid_user    invalid_pass
    Verify Login Error    Invalid username or password

Failed Login With Empty Username
    [Documentation]    Test login fails with empty username
    [Tags]    login    negative
    Navigate To Login Page
    Enter Password    testpass123
    Click Login Button
    Verify Login Error    Username is required
