*** Settings ***
Library    Browser

*** Test Cases ***
Test Basic Browser
    New Browser    chromium    headless=True
    New Context
    New Page    https://www.google.com
    Get Title
    Close Browser
