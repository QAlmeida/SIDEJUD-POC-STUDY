*** Settings ***
Variables   ../config/variables.py
Resource    ../keywords/login_keywords.robot
Resource    ../keywords/browser_keywords.robot

Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Debug Menu Navigation
    [Documentation]    Debug menu navigation issue
    [Tags]    debug
    
    # Login
    Dado que o usuario realize o login valido
    
    # Capturar estado inicial
    Sleep    5s
    Take Screenshot    01_after_login
    
    # Verificar backdrop
    ${backdrop_count}=    Get Element Count    css=.mat-drawer-backdrop
    Log To Console    Backdrop count: ${backdrop_count}
    
    # Verificar botão hamburger
    ${hamburger_visible}=    Run Keyword And Return Status    Wait For Elements State    css=button.btn-hamburger    visible    timeout=5s
    Log To Console    Hamburger visible: ${hamburger_visible}
    
    IF    ${hamburger_visible}
        Take Screenshot    02_before_hamburger_click
        Browser.Click    css=button.btn-hamburger
        Sleep    2s
        Take Screenshot    03_after_hamburger_click
        
        # Fechar backdrop se aparecer
        ${backdrop_count}=    Get Element Count    css=.mat-drawer-backdrop.mat-drawer-shown
        Log To Console    Backdrop count after hamburger: ${backdrop_count}
        IF    ${backdrop_count} > 0
            Click    css=.mat-drawer-backdrop
            Sleep    1s
            Take Screenshot    04_after_backdrop_close
        END
        
        # Verificar ui-accordion-header
        ${accordion_count}=    Get Element Count    css=.ui-accordion-header
        Log To Console    ui-accordion-header count: ${accordion_count}
        
        # Clicar no primeiro accordion
        TRY
            Wait For Elements State    css=.ui-accordion-header >> nth=0    visible    timeout=5s
            Click    css=.ui-accordion-header >> nth=0
            Sleep    2s
            Take Screenshot    05_after_accordion_click
            
            # Verificar submenu items detalhadamente
            ${content_count}=    Get Element Count    css=.ui-accordion-content
            ${any_div_count}=    Get Element Count    css=.ui-accordion-content div
            ${labels}=    Get Element Count    css=.ui-accordion-content label
            ${inputs}=    Get Element Count    css=.ui-accordion-content input[type="radio"]
            
            Log To Console    ui-accordion-content count: ${content_count}
            Log To Console    Divs count: ${any_div_count}
            Log To Console    Labels count: ${labels}
            Log To Console    Radio inputs count: ${inputs}
            
            # Tentar clicar no radio input
            TRY
                ${has_radio}=    Run Keyword And Return Status    Wait For Elements State    css=.ui-accordion-content input[type="radio"] >> nth=0    visible    timeout=3s
                IF    ${has_radio}
                    Click    css=.ui-accordion-content input[type="radio"] >> nth=0
                    Sleep    2s
                    Take Screenshot    06_after_radio_click
                    ${url}=    Get Url
                    Log To Console    URL after radio click: ${url}
                ELSE
                    Log To Console    Radio not visible, trying div
                    Click    css=.ui-accordion-content div >> nth=0
                    Sleep    2s
                    ${url}=    Get Url
                    Log To Console    URL after div click: ${url}
                END
            EXCEPT    AS    ${error}
                Log To Console    Error clicking: ${error}
            END
            
        EXCEPT    AS    ${error}
            Log To Console    Error: ${error}
            Take Screenshot    05_error
        END
        
        Take Screenshot    06_final_state
    END
