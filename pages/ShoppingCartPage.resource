*** Settings ***
Documentation     Page Object: ShoppingCartPage
Library           Browser


*** Variables ***
# locators
${LBL_TOTAL_PRICE}    xpath=//*[@id='content']/div[2]/div/table//strong[text()='Total:']//following::td
${BTN_CHECKOUT}       css=a[class='btn btn-primary']


*** Keywords ***
Get Total Price
    [Documentation]    Returns the total price text, or None if it cannot be read.
    TRY
        ${price}=    Get Text    ${LBL_TOTAL_PRICE}
        RETURN    ${price}
    EXCEPT    AS    ${error}
        Log To Console    Unable to retrieve total price: ${error}
        RETURN    ${None}
    END

Click On Checkout
    Click    ${BTN_CHECKOUT}

Is Page Loaded
    [Documentation]    True if the Checkout button is visible.
    TRY
        ${count}=    Get Element Count    ${BTN_CHECKOUT}
        IF    ${count} == 0    RETURN    ${False}
        ${visible}=    Get Element States    ${BTN_CHECKOUT}    then    bool(value & visible)
        RETURN    ${visible}
    EXCEPT
        RETURN    ${False}
    END