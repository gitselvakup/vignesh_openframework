*** Settings ***
Documentation     End-to-End Test on Demo E-commerce Application
...
...               1) Register a new account
...               2) Logout after registration
...               3) Login with the same account
...               4) Search for a product and add it to the shopping cart
...               5) Verify cart contents
...               6) Checkout (skipped - not available on the demo site)
Resource          ../config/config.resource
Resource          ../pages/HomePage.resource
Resource          ../pages/RegistrationPage.resource
Resource          ../pages/LoginPage.resource
Resource          ../pages/MyAccountPage.resource
Resource          ../pages/LogoutPage.resource
Resource          ../pages/SearchResultsPage.resource
Resource          ../pages/ProductPage.resource
Resource          ../pages/ShoppingCartPage.resource
Library           ../utils/RandomDataUtil.py
Test Setup        Open Application
Test Teardown     Close Application


*** Test Cases ***
Execute End To End Test Flow
    [Tags]    end-to-end
    ${registered_email}=    Perform Registration
    Log To Console    ✅ Registration is completed!

    Perform Logout
    Log To Console    ✅ Logout is completed!

    Perform Login    ${registered_email}
    Log To Console    ✅ Login is completed!

    Add Product To Cart
    Log To Console    ✅ Product added to cart!

    Verify Shopping Cart
    Log To Console    ✅ Shopping cart verification completed!

    # Step 6: Perform checkout (skipped for demo site)


*** Keywords ***
Perform Registration
    [Documentation]    Registers a new user and returns the generated email.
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

    RegistrationPage.Set Password    ${PASSWORD}
    RegistrationPage.Set Confirm Password    ${PASSWORD}

    RegistrationPage.Set Privacy Policy
    RegistrationPage.Click Continue

    ${confirmation_msg}=    RegistrationPage.Get Confirmation Msg
    Should Contain    ${confirmation_msg}    Your Account Has Been Created!
    RETURN    ${email}

Perform Logout
    MyAccountPage.Click Logout
    ${visible}=    LogoutPage.Is Continue Button Visible
    Should Be True    ${visible}     msg=Continue button is not visible after logout.
    LogoutPage.Click Continue
    ${home_exists}=    HomePage.Is HomePage Exists
    Should Be True    ${home_exists}

Perform Login
    [Arguments]    ${email}
    Go To    ${BASE_URL}
    HomePage.Click My Account
    HomePage.Click Login
    LoginPage.Login With Credentials    ${email}    ${PASSWORD}
    ${is_logged_in}=    MyAccountPage.Is My Account Page Exists
    Should Be True    ${is_logged_in}

Add Product To Cart
    HomePage.Enter Product Name    ${PRODUCT_NAME}
    HomePage.Click Search

    ${page_exists}=    SearchResultsPage.Is Search Results Page Exists
    Should Be True    ${page_exists}
    ${product_exists}=    SearchResultsPage.Is Product Exist    ${PRODUCT_NAME}
    Should Be True    ${product_exists}

    SearchResultsPage.Select Product    ${PRODUCT_NAME}
    ProductPage.Set Quantity    ${PRODUCT_QUANTITY}
    ProductPage.Add To Cart
    Sleep    3s
    ${confirmed}=    ProductPage.Is Confirmation Message Visible
    Should Be True    ${confirmed}

Verify Shopping Cart
    ProductPage.Click Items To Navigate To Cart
    ProductPage.Click View Cart
    Log To Console    🛒 Navigated to shopping cart!
    ${total}=    ShoppingCartPage.Get Total Price
    Should Be Equal    ${total}    ${TOTAL_PRICE}
    Sleep  10s