*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/telacadastroferiado_keywords.robot
Resource    ../../keywords/edicaoferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Confirmar a exclusao de feriado que nao pode ser excluido
    [Documentation]    Validar que sistema impede exclusao de feriados que nao podem ser excluidos
    [Tags]    exclusao    negativo    feriado-bancario

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Dado que o usuario esteja na tela de detalhamento do feriado
    E o feriado nao possa ser excluido
    E clique no botao EXCLUIR
    Quando selecionar o botao SIM no box de confirmacao
    Entao o feriado nao sera excluido
    E a aplicacao exibira mensagem de erro



