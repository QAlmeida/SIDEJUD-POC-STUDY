*** Settings ***
Library    Browser
Library    DateTime
Variables    ../config/variables.py

*** Keywords ***
Abrir Browser
    [Documentation]    Abre o browser com timeout estendido para ambientes instáveis
    [Arguments]    ${url}=${URL_RLS}
    
    New Browser    browser=${BROWSER_TYPE}
    ...    headless=${HEADLESS}
    ...    slowMo=${SLOW_MO}

    # Context com viewport ajustado para telas menores
    New Context    viewport={'width': ${VIEWPORT_WIDTH}, 'height': ${VIEWPORT_HEIGHT}}
    New Page    ${url}
    IF    '${PAGE_ZOOM}' != ''
        Wait For Elements State    css=body    visible    timeout=${DEFAULT_TIMEOUT}
        ${body}=    Get Element    css=body
        Evaluate JavaScript    ${body}    el => el.style.zoom = "${PAGE_ZOOM}"
    END
    
    # Define timeout global de 60s para ambientes instáveis
    Set Browser Timeout    60s
    
    Wait For Load State    networkidle

Inicializar Novo Browser
    [Documentation]    Inicializa um novo browser
    [Arguments]    ${url}
    
    New Browser    browser=${BROWSER_TYPE}
    ...    headless=${HEADLESS}
    ...    slowMo=${SLOW_MO}

    # Context com viewport ajustado para telas menores
    New Context    viewport={'width': ${VIEWPORT_WIDTH}, 'height': ${VIEWPORT_HEIGHT}}
    New Page
    IF    '${PAGE_ZOOM}' != ''
        Wait For Elements State    css=body    visible    timeout=${DEFAULT_TIMEOUT}
        ${body}=    Get Element    css=body
        Evaluate JavaScript    ${body}    el => el.style.zoom = "${PAGE_ZOOM}"
    END
    
    # Define timeout global de 60s para ambientes instáveis
    Set Browser Timeout    60s

    Run Keyword If    '${url}' != ''    Go To    ${url}
    Run Keyword If    '${url}' != ''    Wait For Load State    networkidle

Navegar Para URL
    [Documentation]    Navega para URL se browser já estiver aberto
    [Arguments]    ${url}
    
    Run Keyword If    '${url}' != ''    Go To    ${url}
    Run Keyword If    '${url}' != ''    Wait For Load State    networkidle

Fechar Browser
    [Documentation]    Fecha o browser e limpa recursos
    Close Browser

Tirar Screenshot
    [Documentation]    Captura screenshot da tela atual
    [Arguments]    ${nome_arquivo}
    
    ${timestamp}=    Get Current Date    result_format=%Y%m%d_%H%M%S
    ${screenshot_path}=    Set Variable    results/screenshots/${nome_arquivo}_${timestamp}.png
    Take Screenshot    ${screenshot_path}
    Log    Screenshot salvo em: ${screenshot_path}

Aguardar Elemento Visivel
    [Documentation]    Aguarda elemento ficar visivel na tela
    [Arguments]    ${locator}    ${timeout}=${DEFAULT_TIMEOUT}
    
    Wait For Elements State    ${locator}    visible    timeout=${timeout}

Clicar Elemento
    [Documentation]    Clica em um elemento
    [Arguments]    ${locator}    ${timeout}=${DEFAULT_TIMEOUT}
    
    Wait For Elements State    ${locator}    visible    timeout=${timeout}
    Click    ${locator}

Preencher Campo
    [Documentation]    Preenche um campo de texto
    [Arguments]    ${locator}    ${texto}
    
    Fill Text    ${locator}    ${texto}
    Log    Campo preenchido: ${locator} = ${texto}
