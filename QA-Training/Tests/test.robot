*** Settings ***
Resource    ../Resources/App.resource
Resource    ../Resources/CustomerPage.resource

Suite Setup        Launch Browser    ${URL}    ${login_txt_username}
Suite Teardown     Capture Page Screenshot

*** Variables ***
${URL}    https://marmelab.com/react-admin-demo/
${USERNAME}    demo
${PASSWORD}    demo


*** Test Cases ***

TEST-000001
    [Documentation]   This is a sample test case
    Login Customer  ${USERNAME}  ${PASSWORD}
    Sleep  5s

TEST-000002
    ${users}    Get Random Customer
    FOR    ${user}    IN     @{users}
        Go to Customers Page
        Create Customer    ${user}
        Verify Customer Is Added    ${user}
        Click Element    ${nav_btn_customers}   
    END


*** Keywords ***
Launch Browser
    [Arguments]   ${url}  ${element_to_wait}
    Open Browser  ${url}  chrome    options=add_argument("--start-maximized")
    Wait Until Element Is Visible    ${element_to_wait}

Login Customer
    [Arguments]  ${username}=${USERNAME}  ${password}=${PASSWORD}
    Input Text    ${login_txt_username}    ${username}
    Input Text  ${login_txt_password}  ${password}
    Capture Page Screenshot
    Click Button  ${login_btn_submit}
    #Wait Until Element Is Visible    ${dashboard_hdr}    error=Dashbord not found

    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${dashboard_hdr}

    IF    ${status}
        Log To Console    Login Successful

    ELSE    
        Log To Console    Login Failed
    END

Verify Customer Is Added
    [Arguments]    ${user}
    Go to Customers Page
    Wait Until Element Is Not Visible    (${table_row})[1]//td//div[(contains(@class, "MuiAvatar-colorDefault") and text())]
    Wait Until Element Is Visible    (${table_row})[1]//td//div[(contains(@class, "MuiAvatar-colorDefault") and text())]
    ${fetched_name}    Get Text    ((${table_row})[1]//td)[2]
    IF    "\\n" in """${fetched_name}"""
        ${fetched_name}    Evaluate    """${fetched_name}""".replace("\\n", "")[1:]
    END
    # Should Be Equal As String    ${user['name'].split(" ")[0]} ${user['name'].split(" ")[1]}    ${fetched_name}
    Should Contain  ${user['name']}   ${fetched_name}