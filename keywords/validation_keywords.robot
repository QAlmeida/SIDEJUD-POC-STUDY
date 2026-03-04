*** Settings ***
Library    Browser
Resource   browser_keywords.robot

*** Keywords ***
Validar Titulo Pagina
    [Documentation]    Valida o titulo da pagina
    [Arguments]    ${titulo_esperado}
    
    ${titulo_atual}=    Get Title
    Should Contain    ${titulo_atual}    ${titulo_esperado}
    Log    Titulo da pagina validado: ${titulo_atual}
    
Validar URL Atual
    [Documentation]    Valida a URL atual
    [Arguments]    ${url_esperada}
    
    ${url_atual}=    Get Url
    Should Contain    ${url_atual}    ${url_esperada}
    Log    URL atual validada: ${url_atual}
    
Validar Elemento Presente
    [Documentation]    Valida se elemento esta presente na pagina
    [Arguments]    ${locator}
    
    Wait For Elements State    ${locator}    visible    timeout=${DEFAULT_TIMEOUT}
    Log    Elemento validado como presente: ${locator}
