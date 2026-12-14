*** Settings ***
Documentation     Test Case: User Logout
...
...               Steps:
...               1) Navigate to the application URL
...               2) Go to Login page from Home page
...               3) Login with valid credentials
...               4) Verify 'My Account' page
...               5) Click on Logout link
...               6) Click on Continue button
...               7) Verify user is redirected to Home Page
Resource          ../config/config.resource
Resource          ../pages/HomePage.resource
Resource          ../pages/LoginPage.resource
Resource          ../pages/MyAccountPage.resource
Resource          ../pages/LogoutPage.resource
Test Setup        Open Application
Test Teardown     Close Application


*** Test Cases ***
User Logout Test
    [Tags]    master    regression
    HomePage.Click My Account
    HomePage.Click Login

    LoginPage.Login With Credentials    ${EMAIL}    ${PASSWORD}

    ${is_logged_in}=    MyAccountPage.Is My Account Page Exists
    Should Be True    ${is_logged_in}

    MyAccountPage.Click Logout

    ${visible}=    LogoutPage.Is Continue Button Visible
    Should Be True    ${visible}

    LogoutPage.Click Continue
    LogoutPage.Verify The Title
    ${home_exists}=    HomePage.Is HomePage Exists
    Should Be True    ${home_exists}
