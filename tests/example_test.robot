*** Settings ***
Library    SeleniumLibrary
Library    ../resources/env_loader.py

*** Variables ***
${BROWSER}    ${None}
${URL}        ${None}

*** Test Cases ***
Example Test With Environment Variables
    ${BROWSER}=    Get Browser
    ${URL}=        Get Base Url
    Open Browser    ${URL}    ${BROWSER}
    Title Should Be    Example Domain
    Close Browser

*** Keywords ***
