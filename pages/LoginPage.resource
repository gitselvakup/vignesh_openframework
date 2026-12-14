*** Settings ***
Documentation     Page Object: LoginPage
Library           Browser


*** Variables ***
# locators
${TXT_EMAIL_ADDRESS}     css=#input-email
${TXT_PASSWORD}          css=#input-password
${BTN_LOGIN}             css=input[value="Login"]
${TXT_ERROR_MESSAGE}     css=.alert.alert-danger.alert-dismissible


*** Keywords ***
Set Email
    [Documentation]    Sets the email address in the email field.
    [Arguments]    ${email}
    Fill Text    ${TXT_EMAIL_ADDRESS}    ${email}

Set Password
    [Documentation]    Sets the password in the password field.
    [Arguments]    ${pwd}
    Fill Text    ${TXT_PASSWORD}    ${pwd}

Click Login Button
    [Documentation]    Clicks the login button.
    Click    ${BTN_LOGIN}

Login With Credentials
    [Documentation]    Performs the complete login action.
    [Arguments]    ${email}    ${password}
    Set Email    ${email}
    Set Password    ${password}
    Click Login Button

Get Login Error Message
    [Documentation]    Returns the login error message text.
    ${msg}=    Get Text    ${TXT_ERROR_MESSAGE}
    RETURN    ${msg}