*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Filtrar lista por data
    [Documentation]    aplicar filtro por data especifica e validar resultados
    [Tags]    pesquisa    funcional

    Dado que o usuario esteja na tela de feriado
    E selecione apenas a data final que contenha feriado cadastrado
    Quando clicar no botao "Filtrar"
    Entao na tela abaixo serao exibidos todos os registro encontrados


