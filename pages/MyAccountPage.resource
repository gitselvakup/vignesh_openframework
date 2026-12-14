*** Settings ***
Documentation     Page Object: MyAccountPage
Library           Browser


*** Variables ***
# locators
${MSG_HEADING}     css=h2:has-text("My Account")
${LNK_LOGOUT}      text='Logout' >> nth=1


*** Keywords ***
Is My Account Page Exists
    [Documentation]    Returns True if the My Account heading becomes visible (waits up to 5s).
    TRY
        Wait For Elements State    ${MSG_HEADING}    visible    timeout=5s
        RETURN    ${True}
    EXCEPT    AS    ${error}
        Log To Console    Error checking My Account page heading visibility: ${error}
        RETURN    ${False}
    END

Click Logout
    [Documentation]    Clicks on the Logout link.
    TRY
        Click    ${LNK_LOGOUT}
    EXCEPT    AS    ${error}
        Log To Console    Unable to click Logout link: ${error}
        Fail    ${error}
    END

Get My Account Page Title
    [Documentation]    Returns the page title.
    ${title}=    Get Title
    RETURN    ${title}