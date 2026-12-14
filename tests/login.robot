*** Settings ***
Documentation     Test Case: Login with Valid Credentials
...
...               Steps:
...               1) Navigate to the application URL
...               2) Navigate to Login page via Home page
...               3) Enter valid credentials and log in
...               4) Verify successful login by checking 'My Account' page presence
Resource          ../config/config.resource
Resource          ../pages/HomePage.resource
Resource          ../pages/LoginPage.resource
Resource          ../pages/MyAccountPage.resource
Test Setup        Open Application
Test Teardown     Close Application


*** Test Cases ***
User Login Test
    [Tags]    master    sanity    regression
    Homepage.Click My Account
    Homepage.Click Login

    LoginPage.Set Email   ${EMAIL}
    LoginPage.Set Password   ${PASSWORD}
    LoginPage.Click Login Button
    # alternatively: LoginPage.Login With Credentials    ${EMAIL}    ${PASSWORD}

    ${is_logged_in}=    MyAccountPage.Is My Account Page Exists
    ${title}=    MyAccountPage.Get My Account Page Title
    Log To Console    My Account Page Title: ${title}
    Should Be True    ${is_logged_in}