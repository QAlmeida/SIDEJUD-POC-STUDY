*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Abrir tela de pesquisa - registro encontrado
    [Documentation]    abrir a tela de pesquisa e validar quando um registro e encontrado
    [Tags]    pesquisa    positivo

    Dado que o usuario esteja na tela de feriado
    E selecione uma data inicial que contenha feriado cadastrado
    E selecione uma data final que contenha feriado cadastrado
    Quando clicar no botao "Filtrar"
    Entao na tela abaixo serao exibidos todos os registro encontrados


