*** Settings ***
Documentation     Test Case: Add Product to Cart
...
...               Steps:
...               1. Navigate to application URL
...               2. Enter an existing product name in the search box
...               3. Click the search button
...               4. Verify the product appears in the search results
...               5. Select the product
...               6. Set quantity
...               7. Add the product to the cart
...               8. Verify the success message
Resource          ../config/config.resource
Resource          ../pages/HomePage.resource
Resource          ../pages/SearchResultsPage.resource
Resource          ../pages/ProductPage.resource
Test Setup        Open Application
Test Teardown     Close Application


*** Test Cases ***
Add Product To Cart Test
    [Tags]    master    regression
    HomePage.Enter Product Name    ${PRODUCT_NAME}
    HomePage.Click Search

    ${page_exists}=    SearchResultsPage.Is Search Results Page Exists
    Should Be True    ${page_exists}

    ${product_exists}=    SearchResultsPage.Is Product Exist    ${PRODUCT_NAME}
    Should Be True    ${product_exists}

    IF    ${product_exists}
        SearchResultsPage.Select Product    ${PRODUCT_NAME}
        ProductPage.Set Quantity    ${PRODUCT_QUANTITY}
        ProductPage.Add To Cart

        ${confirmed}=    ProductPage.Is Confirmation Message Visible
        Should Be True    ${confirmed}
    END