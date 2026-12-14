*** Settings ***
Documentation     Data-driven login tests (CSV and JSON), converted from LoginDataDriven.spec.js.
...               Each data row is one check; a failed row is reported but the loop continues.
Resource          ../config/config.resource
Resource          ../pages/HomePage.resource
Resource          ../pages/LoginPage.resource
Resource          ../pages/MyAccountPage.resource
Library           ../utils/DataProvider.py

*** Variables ***
${CSV_PATH}     ${CURDIR}/../testdata/logindata.csv
${JSON_PATH}    ${CURDIR}/../testdata/logindata.json


*** Test Cases ***
Login Test With CSV Data
    [Tags]    datadriven
    ${rows}=    DataProvider.Get Test Data From Csv    ${CSV_PATH}
    FOR    ${data}    IN    @{rows}
        Run Keyword And Continue On Failure    Login Scenario    ${data}
    END

Login Test With JSON Data
    [Tags]    datadriven    json
    ${rows}=    DataProvider.Get Test Data From Json    ${JSON_PATH}
    FOR    ${data}    IN    @{rows}
        Run Keyword And Continue On Failure    Login Scenario    ${data}
    END


*** Keywords ***
Login Scenario
    [Documentation]    Runs one login scenario from a data row (testName, email, password, expected).
    [Arguments]    ${data}
    Log    Scenario: ${data}[testName]    console=True
    Open Application
    TRY
        HomePage.Click My Account
        HomePage.Click Login
        LoginPage.Login With Credentials    ${data}[email]    ${data}[password]

        IF    '${data}[expected]'.lower() == 'success'
            ${is_logged_in}=    MyAccountPage.Is My Account Page Exists
            Should Be True    ${is_logged_in}    ${data}[testName]: expected successful login
        ELSE
            ${error_message}=    LoginPage.Get Login Error Message
            Should Contain    ${error_message}    Warning: No match
        END
    FINALLY
        Close Application
    END
