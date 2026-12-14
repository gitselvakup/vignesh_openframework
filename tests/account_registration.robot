*** Settings ***
Documentation     Test Case: Account Registration
...
...               Steps:
...               1) Navigate to application URL
...               2) Go to 'My Account' and click 'Register'
...               3) Fill in registration details with random data
...               4) Agree to Privacy Policy and submit the form
...               5) Validate the confirmation message
Resource          ../config/config.resource
Resource          ../pages/HomePage.resource
Resource          ../pages/RegistrationPage.resource
Library           ../utils/RandomDataUtil.py
Test Setup        Open Application
Test Teardown     Close Application


*** Test Cases ***
User Registration Test
    [Tags]    master    sanity    regression    account
    HomePage.Click My Account
    HomePage.Click Register

    ${first_name}=    RandomDataUtil.Get First Name
    RegistrationPage.Set First Name    ${first_name}
    ${last_name}=    RandomDataUtil.Get Last Name
    RegistrationPage.Set Last Name    ${last_name}
    ${email}=    RandomDataUtil.Get Email
    RegistrationPage.Set Email    ${email}
    ${phone}=    RandomDataUtil.Get Phone Number
    RegistrationPage.Set Telephone    ${phone}

    ${password}=    RandomDataUtil.Get Password
    RegistrationPage.Set Password    ${password}
    RegistrationPage.Set Confirm Password    ${password}

    RegistrationPage.Set Privacy Policy
    RegistrationPage.Click Continue

    ${confirmation_msg}=    RegistrationPage.Get Confirmation Msg
    Should Contain    ${confirmation_msg}    Your Account Has Been Created!