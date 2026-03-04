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
Excluir feriado bancario - fluxo principal
    [Documentation]    ES0018_SIDEJUD_Excluir feriado bancario (cenario principal de exclusao)
    [Tags]    exclusao    funcional    feriado-bancario

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no icone de excluir de um feriado bancario da lista
    Entao sera exibida mensagem de confirmacao de exclusao
    Quando confirmar a exclusao
    Entao o feriado sera excluido com sucesso



