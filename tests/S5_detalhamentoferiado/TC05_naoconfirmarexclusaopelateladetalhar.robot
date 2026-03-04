*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/detalhamentoferiado_keywords.robot
Resource    ../../keywords/telacadastroferiado_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Nao confirmar exclusao pela tela de detalhar
    [Documentation]    Cancelar a exclusao de um feriado pela tela de detalhamento (nao confirmar)
    [Tags]    detalhamento    exclusao    negativo

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de pesquisa de feriados
    Dado que o usuario esteja na tela de detalhamento do feriado
    Quando clicar no botao Excluir da listagem
    Entao sera exibida mensagem de confirmacao de exclusao
    Quando clicar no botao NAO
    Entao a exclusao sera cancelada
    E o feriado permanecera na lista
    E o modal de confirmacao sera fechado



