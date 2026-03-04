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
Excluir feriado bancario pela tela de detalhamento
    [Documentation]    Excluir feriado bancario com sucesso pela tela de detalhamento
    [Tags]    exclusao    funcional    feriado-bancario

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Dado que o usuario esteja na tela de detalhamento do feriado
    E o feriado possa ser excluido
    edicaoferiado_keywords.E clique no botao EXCLUIR
    Quando selecionar o botao SIM no box de confirmacao
    edicaoferiado_keywords.Entao o feriado sera excluido com sucesso
    E a aplicacao exibira mensagem de sucesso da exclusao



