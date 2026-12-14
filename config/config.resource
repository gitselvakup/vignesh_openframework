*** Settings ***
Documentation     Test configuration and common setup/teardown.
Library           Browser	


*** Variables ***
${BASE_URL}            https://tutorialsninja.com/demo/
${EMAIL}               tutorialdemo@abc.com
${PASSWORD}            test@123
${PRODUCT_NAME}        MacBook
${PRODUCT_QUANTITY}    2
${TOTAL_PRICE}         $1,204.00
${BROWSER}             chromium
${HEADLESS}            ${False}


*** Keywords ***
Open Application
    [Documentation]    Opens a new browser, context and page on the base URL.
    New Browser    browser=${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1366, 'height': 768}
    New Page    ${BASE_URL}

Close Application
    [Documentation]    Closes the browser.
    Close Browser