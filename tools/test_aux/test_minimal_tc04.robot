*** Settings ***
Library    Browser

*** Test Cases ***
Test Minimal TC04
    New Browser    chromium    headless=False
    New Page    https://sidejud-rls.stg.pdpj.jus.br
    Sleep    10s
    Close Browser
