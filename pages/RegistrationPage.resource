*** Settings ***
Documentation     Page Object: RegistrationPage (converted from RegistrationPage.js)
Library           Browser


*** Variables ***
# locators
${TXT_FIRSTNAME}         css=#input-firstname
${TXT_LASTNAME}          css=#input-lastname
${TXT_EMAIL}             css=#input-email
${TXT_TELEPHONE}         css=#input-telephone
${TXT_PASSWORD}          css=#input-password
${TXT_CONFIRM_PASSWORD}  css=#input-confirm
${CHK_POLICY}            css=input[name="agree"]
${REG_CONTINUE}          css=input[value="Continue"]
${MSG_CONFIRMATION}      css=h1:has-text("Your Account Has Been Created!")


*** Keywords ***
Set First Name
    [Arguments]    ${fname}
    Fill Text    ${TXT_FIRSTNAME}    ${fname}

Set Last Name
    [Arguments]    ${lname}
    Fill Text    ${TXT_LASTNAME}    ${lname}

Set Email
    [Arguments]    ${email}
    Fill Text    ${TXT_EMAIL}    ${email}

Set Telephone
    [Arguments]    ${tel}
    Fill Text    ${TXT_TELEPHONE}    ${tel}

Set Password
    [Arguments]    ${pwd}
    Fill Text    ${TXT_PASSWORD}    ${pwd}

Set Confirm Password
    [Arguments]    ${pwd}
    Fill Text    ${TXT_CONFIRM_PASSWORD}    ${pwd}

Set Privacy Policy
    [Documentation]    Checks the privacy policy checkbox.
    Check Checkbox    ${CHK_POLICY}

Click Continue
    Click    ${REG_CONTINUE}

Get Confirmation Msg
    [Documentation]    Returns the confirmation message text.
    ${msg}=    Get Text    ${MSG_CONFIRMATION}
    RETURN    ${msg}

Complete Registration
    [Documentation]    Complete registration workflow.
    [Arguments]    ${first_name}    ${last_name}    ${email}    ${telephone}    ${password}
    Set First Name    ${first_name}
    Set Last Name    ${last_name}
    Set Email    ${email}
    Set Telephone    ${telephone}
    Set Password    ${password}
    Set Confirm Password    ${password}
    Set Privacy Policy
    Click Continue
    Wait For Elements State    ${MSG_CONFIRMATION}    visible