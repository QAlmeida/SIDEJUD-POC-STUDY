*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Abrir tela de pesquisa - nenhum registro encontrado
    [Documentation]    abrir a tela de pesquisa e validar mensagem quando nao ha registros
    [Tags]    pesquisa    negativo

    Dado que o usuario esteja na tela de feriado
    E selecione uma data inicial que nao contenha feriado cadastrado
    E selecione uma data final que nao contenha feriado cadastrado
    Quando clicar no botao "Filtrar"
    Entao na tela abaixo sera exibida a mensagem "Nenhum registro encontrado"


