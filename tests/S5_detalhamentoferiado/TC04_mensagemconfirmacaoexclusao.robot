*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot
Resource    ../../keywords/detalhamentoferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Exibir mensagem de confirmacao de exclusao pela tela de detalhar
    [Documentation]    Validar que a mensagem de confirmacao e exibida ao tentar excluir pela tela de detalhar
    [Tags]    detalhamento    validacao

    Dado que o usuario esteja na tela de feriado
    E role a tela para baixo
    E escolha um feriado da lista
    Quando clicar no botao Excluir da listagem
    Entao sera exibida mensagem de confirmacao de exclusao



