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
Nao confirmar a exclusao do feriado
    [Documentation]    Nao confirmar a exclusao do feriado
    [Tags]    exclusao    negativo    feriado-bancario

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no icone de excluir de um feriado da lista
    Entao sera exibida mensagem de confirmacao de exclusao
    Quando clicar no botao NAO
    Entao a exclusao sera cancelada



