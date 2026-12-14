*** Settings ***
Documentation     Page Object: SearchResultsPage
Library           Browser


*** Variables ***
# locators
${SEARCH_PAGE_HEADER}     css=#content h1
${SEARCH_PRODUCTS}        css=h4>a


*** Keywords ***
Is Search Results Page Exists
    [Documentation]    True if the header text contains 'Search -'.
    TRY
        ${header}=    Get Text    ${SEARCH_PAGE_HEADER}    
        ${exists}=    Evaluate    'Search -' in $header
        RETURN    ${exists}
    EXCEPT
        RETURN    ${False}
    END

Is Product Exist
    [Documentation]    True if a product with the given name is in the results.
    [Arguments]    ${product_name}
    TRY
        ${products}=    Get Elements    ${SEARCH_PRODUCTS}     # 3 elements found
        FOR    ${product}    IN    @{products}
            ${title}=    Get Text    ${product}
            IF    $title == $product_name    RETURN    ${True}
        END
    EXCEPT    AS    ${error}
        Log To Console    Error checking product existence: ${error}
    END
    RETURN    ${False}

Select Product
    [Documentation]    Clicks the product with the given name. Returns True if found, else False.
    [Arguments]    ${product_name}
    TRY
        ${products}=    Get Elements    ${SEARCH_PRODUCTS}
        FOR    ${product}    IN    @{products}
            ${title}=    Get Text    ${product}
            IF    $title == $product_name
                Click    ${product}
                RETURN    ${True}
            END
        END
        Log To Console    Product not found: ${product_name}
    EXCEPT    AS    ${error}
        Log To Console    Error selecting product: ${error}
    END
    RETURN    ${False}

Get Product Count
    [Documentation]    Number of products in the search results.
    ${count}=    Get Element Count    ${SEARCH_PRODUCTS}
    RETURN    ${count}