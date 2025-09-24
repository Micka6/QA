*** Settings ***
Library    SeleniumLibrary
Variables   ../Variables/customerpage.py


*** Keywords ***
Go to Customers Page
    Click Element    ${nav_btn_customers}
    Wait Until Element Is Visible    //table//tbody//tr

Create Customer
    [Arguments]    ${user}
    Click Element    ${customers_btn_create}
    Wait Until Element Is Visible    ${customer_txt_first_name}
    Input Text    ${customer_txt_first_name}    ${user['name'].split(" ")[0]}
    Input Text    ${customer_txt_last_name}    ${user['name'].split(" ")[1]}
    Input Text    ${customer_txt_email}    ${user['email']}
    Input Text    ${customer_txt_birthday}    ${user['birthday']}
    Input Text    ${customer_txt_address}    ${user['address']['street']} ${user['address']['suite']}
    Input Text    ${customer_txt_city}    ${user['address']['city']}
    Input Text    ${customer_txt_zipcode}    ${user['address']['zipcode']}
    Input Text    ${customer_txt_stateAbbr}    ${user['address']['city'][:2].upper()}
    input Text    ${customer_txt_password}    ${user['password']}
    Input Text    ${customer_txt_confirm_password}    ${user['password']}
    Click Button    ${customer_btn_save}

    Wait Until Element is Visible    ${customer_alert_success}
    Capture Page Screenshot 


