*** Settings ***
Documentation     Page Object: HomePage
Library           Browser


*** Variables ***
# locators
${LNK_MY_ACCOUNT}     css=span:has-text("My Account")
${LNK_REGISTER}       css=a:has-text("Register")
${LNK_LOGIN}          css=a:has-text("Login")
${TXT_SEARCHBOX}      css=input[placeholder="Search"]
${BTN_SEARCH}         css=#search button[type="button"]


*** Keywords ***
Is HomePage Exists
    [Documentation]    Returns True if the page has a title.
    ${title}=    Get Title
    ${exists}=    Evaluate    bool($title)
    RETURN    ${exists}

Click My Account
    [Documentation]    Click "My Account" link.
    TRY
        Click    ${LNK_MY_ACCOUNT}
    EXCEPT    AS    ${error}
        Log To Console    Exception occurred while clicking 'My Account': ${error}
        Fail    ${error}
    END

Click Register
    [Documentation]    Click "Register" link.
    TRY
        Click    ${LNK_REGISTER}
    EXCEPT    AS    ${error}
        Log To Console    Exception occurred while clicking 'Register': ${error}
        Fail    ${error}
    END

Click Login
    [Documentation]    Click "Login" link.
    TRY
        Click    ${LNK_LOGIN}
    EXCEPT    AS    ${error}
        Log To Console    Exception occurred while clicking 'Login': ${error}
        Fail    ${error}
    END

Enter Product Name
    [Documentation]    Enter product name in the search box.
    [Arguments]    ${p_name}
    TRY
        Fill Text    ${TXT_SEARCHBOX}    ${p_name}
    EXCEPT    AS    ${error}
        Log To Console    Exception occurred while entering product name: ${error}
        Fail    ${error}
    END

Click Search
    [Documentation]    Click the search button.
    TRY
        Click    ${BTN_SEARCH}
    EXCEPT    AS    ${error}
        Log To Console    Exception occurred while clicking 'Search': ${error}
        Fail    ${error}
    END
