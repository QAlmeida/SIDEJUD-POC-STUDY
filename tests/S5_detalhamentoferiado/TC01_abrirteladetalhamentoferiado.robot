*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/detalhamentoferiado_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Abrir tela de detalhamento do feriado
    [Documentation]    Abrir a tela de detalhamento de um feriado e validar informacoes exibidas
    [Tags]    detalhamento    funcional

    Dado que o usuario esteja na tela de feriado
    E role a tela para baixo
    E escolha um feriado da lista
    Quando clicar no icone OLHO (botao detalhar)
    Entao sera exibida a tela de detalhamento do feriado



