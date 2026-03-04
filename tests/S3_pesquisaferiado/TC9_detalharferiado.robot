*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Detalhar feriado
    [Documentation]    abrir detalhes de um feriado e validar informacoes exibidas
    [Tags]    pesquisa    funcional

    Dado que o usuario esteja na tela de feriado
    E role a tela para baixo
    E escolha um feriado da lista
    Quando clicar no icone OLHO (botao detalhar)
    Entao sera exibida a tela de detalhamento do feriado


