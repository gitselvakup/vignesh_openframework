*** Settings ***
Documentation     Page Object: CheckoutPage (converted from CheckoutPage.js)
Library           Browser


*** Variables ***
# locators
${RADIO_GUEST}                      css=input[value="guest"]
${BTN_CONTINUE}                     css=#button-account
${TXT_FIRST_NAME}                   css=#input-payment-firstname
${TXT_LAST_NAME}                    css=#input-payment-lastname
${TXT_ADDRESS1}                     css=#input-payment-address-1
${TXT_ADDRESS2}                     css=#input-payment-address-2
${TXT_CITY}                         css=#input-payment-city
${TXT_PIN}                          css=#input-payment-postcode
${DRP_COUNTRY}                      css=#input-payment-country
${DRP_STATE}                        css=#input-payment-zone
${BTN_CONTINUE_BILLING_ADDRESS}     css=#button-payment-address
${BTN_CONTINUE_DELIVERY_ADDRESS}    css=#button-shipping-address
${TXT_DELIVERY_METHOD}              css=textarea[name="comment"]
${BTN_CONTINUE_SHIPPING_ADDRESS}    css=#button-shipping-method
${CHKBOX_TERMS}                     css=input[name="agree"]
${BTN_CONTINUE_PAYMENT_METHOD}      css=#button-payment-method
${LBL_TOTAL_PRICE}                  css=strong:has-text("Total:") + td
${BTN_CONF_ORDER}                   css=#button-confirm
${LBL_ORDER_CON_MSG}                css=#content h1


*** Keywords ***
Is Checkout Page Exists
    [Documentation]    True if the page title is "Checkout".
    ${title}=    Get Title
    ${exists}=    Evaluate    $title == "Checkout"
    RETURN    ${exists}

Choose Checkout Option
    [Arguments]    ${checkout_option}
    IF    $checkout_option == "Guest Checkout"
        Click    ${RADIO_GUEST}
    END

Click On Continue
    Click    ${BTN_CONTINUE}

Set First Name
    [Arguments]    ${first_name}
    Fill Text    ${TXT_FIRST_NAME}    ${first_name}

Set Last Name
    [Arguments]    ${last_name}
    Fill Text    ${TXT_LAST_NAME}    ${last_name}

Set Address1
    [Arguments]    ${address1}
    Fill Text    ${TXT_ADDRESS1}    ${address1}

Set Address2
    [Arguments]    ${address2}
    Fill Text    ${TXT_ADDRESS2}    ${address2}

Set City
    [Arguments]    ${city}
    Fill Text    ${TXT_CITY}    ${city}

Set Pin
    [Arguments]    ${pin}
    Fill Text    ${TXT_PIN}    ${pin}

Set Country
    [Arguments]    ${country}
    Select Options By    ${DRP_COUNTRY}    label    ${country}

Set State
    [Arguments]    ${state}
    Select Options By    ${DRP_STATE}    label    ${state}

Click On Continue After Billing Address
    Click    ${BTN_CONTINUE_BILLING_ADDRESS}

Click On Continue After Delivery Address
    Click    ${BTN_CONTINUE_DELIVERY_ADDRESS}

Set Delivery Method Comment
    [Arguments]    ${delivery_msg}
    Fill Text    ${TXT_DELIVERY_METHOD}    ${delivery_msg}

Click On Continue After Delivery Method
    Click    ${BTN_CONTINUE_SHIPPING_ADDRESS}

Select Terms And Conditions
    Check Checkbox    ${CHKBOX_TERMS}

Click On Continue After Payment Method
    Click    ${BTN_CONTINUE_PAYMENT_METHOD}

Get Total Price Before Conf Order
    ${price}=    Get Text    ${LBL_TOTAL_PRICE}
    RETURN    ${price}

Click On Confirm Order
    [Documentation]    Accepts any alert dialog that appears, then clicks Confirm Order.
    Handle Future Dialogs    action=accept
    Click    ${BTN_CONF_ORDER}

Is Order Placed
    [Documentation]    True if the page shows "Your order has been placed!".
    TRY
        Get Text    ${LBL_ORDER_CON_MSG}    ==    Your order has been placed!
        RETURN    ${True}
    EXCEPT    AS    ${error}
        Log To Console    Error verifying order placement: ${error}
        RETURN    ${False}
    END