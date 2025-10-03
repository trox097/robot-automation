*** Settings ***
Library    SeleniumLibrary
Library    env_loader.py

*** Variables ***
${TIMEOUT}    10s

*** Keywords ***
Open Test Browser
    [Documentation]    Opens browser using environment variables
    ${BROWSER}=    Get Browser
    ${URL}=        Get Base Url
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT}

Close Test Browser
    [Documentation]    Closes all browser windows
    Close All Browsers

Wait And Click Element
    [Documentation]    Wait for element and click it
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    Click Element    ${locator}

Wait And Input Text
    [Documentation]    Wait for element and input text
    [Arguments]    ${locator}    ${text}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    Input Text    ${locator}    ${text}

Verify Page Title
    [Documentation]    Verify the page title contains expected text
    [Arguments]    ${expected_title}
    Title Should Be    ${expected_title}

Verify Element Text
    [Documentation]    Verify element contains expected text
    [Arguments]    ${locator}    ${expected_text}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    Element Should Contain    ${locator}    ${expected_text}

Take Screenshot On Failure
    [Documentation]    Takes screenshot when test fails
    Run Keyword If Test Failed    Capture Page Screenshot
