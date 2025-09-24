*** Settings ***
Library    SeleniumLibrary
Variables    ../Variables/variable.py
Library    ../Library/CustomLibrary.py


*** Keywords ***

Refresh Current Page
    Click Button    ${btn_refresh}
    Wait Until Element Is Visible    ${loading_icon}
    Wait Until Element Is Not Visible    ${loading_icon}