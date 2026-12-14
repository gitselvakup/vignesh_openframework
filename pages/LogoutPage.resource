*** Settings ***
Documentation     Page Object: LogoutPage (converted from LogoutPage.js)
Library           Browser
Resource          HomePage.resource


*** Variables ***
# locators
${BTN_CONTINUE}     css=.btn.btn-primary
# {BTN_CONTINUE}     css=a:has-text("Continue")
# ${BTN_CONTINUE}    xpath=//div[@id="content"]//a[normalize-space(.)="Continue"]
# alternative: css=a:has-text("Continue")


*** Keywords ***
Click Continue
    [Documentation]    Clicks the Continue button after logout (user lands on HomePage).
    Click    ${BTN_CONTINUE}

Is Continue Button Visible
    [Documentation]    Returns True if the Continue button becomes visible (waits up to 5s).
    TRY
        Wait For Elements State    ${BTN_CONTINUE}    visible    timeout=5s
        RETURN    ${True}
    EXCEPT
        RETURN    ${False}
    END

Verify The Title
    Is HomePage Exists