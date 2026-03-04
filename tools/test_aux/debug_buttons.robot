*** Settings ***
Variables   ../config/variables.py
Resource    ../keywords/login_keywords.robot
Resource    ../keywords/browser_keywords.robot
Resource    ../keywords/telacadastroferiado_keywords.robot

Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Debug Botoes Feriados
    [Documentation]    Debug botoes na tela de feriados
    [Tags]    debug
    
    Dado que o usuario realize o login valido
    telacadastroferiado_keywords.E navegue para a tela de pesquisa de feriados
    Sleep    3s
    
    # Verificar URL final
    ${url}=    Get Url
    Log To Console    Final URL: ${url}
    
    # Verificar se tem botões com texto relevante
    ${all_buttons}=    Get Element Count    css=button
    Log To Console    Total buttons: ${all_buttons}
