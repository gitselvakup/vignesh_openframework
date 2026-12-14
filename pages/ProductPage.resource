*** Settings ***
Documentation     Page Object: ProductPage 
Library           Browser


*** Variables ***
# locators
${TXT_QUANTITY}     css=input[name="quantity"]
${BTN_ADD_TO_CART}  css=#button-cart
${CNF_MSG}          css=.alert.alert-success.alert-dismissible
${BTN_ITEMS}        css=#cart
${LNK_VIEW_CART}    css=strong:has-text("View Cart")


*** Keywords ***
Set Quantity
    [Arguments]    ${qty}
    Fill Text    ${TXT_QUANTITY}    ${EMPTY}
    Fill Text    ${TXT_QUANTITY}    ${qty}

Add To Cart
    Click    ${BTN_ADD_TO_CART}

Is Confirmation Message Visible
    [Documentation]    True if the success alert becomes visible (waits up to 5s).
    TRY
        Wait For Elements State    ${CNF_MSG}    visible    timeout=5s
        RETURN    ${True}
    EXCEPT    AS    ${error}
        Log To Console    Confirmation message not found: ${error}
        RETURN    ${False}
    END

Click Items To Navigate To Cart
    Click    ${BTN_ITEMS}

Click View Cart
    Click    ${LNK_VIEW_CART}

Add Product To Cart
    [Documentation]    Complete workflow to add a product to the cart.
    [Arguments]    ${quantity}
    Set Quantity    ${quantity}
    Add To Cart
    Is Confirmation Message Visible