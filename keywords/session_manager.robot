*** Settings ***
Documentation    Gerenciador de sessao global para manter o browser aberto entre suites
Variables   ../config/variables.py
Resource    ../keywords/browser_keywords.robot
Resource    ../keywords/login_keywords.robot

*** Keywords ***
Inicializar Sessao Global
    [Documentation]    Abre o browser e faz login uma unica vez para todas as suites
    Log    Iniciando sessao global...
    Abrir Browser    ${URL_RLS}
    Dado que o usuario realize o login valido

Finalizar Sessao Global
    [Documentation]    Fecha o browser no final de todas as suites
    Log    Finalizando sessao global...
    Fechar Browser

Verificar E Restaurar Sessao
    [Documentation]    Verifica se a sessao ainda esta ativa e restaura se necessario
    ${login_detectado}=    Run Keyword And Return Status    
    ...    Wait For Elements State    xpath=//*[@id="username"]    visible    timeout=2s
    Run Keyword If    ${login_detectado}    Realizar Login Completo
    
Navegar Para Inicio
    [Documentation]    Navega para a pagina inicial do sistema
    Go To    ${URL_RLS}
    Sleep    2s
