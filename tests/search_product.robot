*** Settings ***
Documentation     Test Case: Product Search
...
...               Steps:
...               1) Navigate to the application URL
...               2) Enter the product name in the search field
...               3) Click the search button
...               4) Verify if the product is displayed in the search results
Resource          ../config/config.resource
Resource          ../pages/HomePage.resource
Resource          ../pages/SearchResultsPage.resource
Test Setup        Open Application
Test Teardown     Close Application


*** Test Cases ***
Product Search Test
    [Tags]    master    regression
    HomePage.Enter Product Name    ${PRODUCT_NAME}
    HomePage.Click Search

    ${page_exists}=    SearchResultsPage.Is Search Results Page Exists
    Should Be True    ${page_exists}

    ${product_found}=    SearchResultsPage.Is Product Exist    ${PRODUCT_NAME}
    Should Be True    ${product_found}