*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Limpar filtros
    [Documentation]    aplicar filtros e usar limpar filtros; validar que a lista retorna ao estado completo
    [Tags]    pesquisa    funcional

    Dado que o usuario esteja na tela de feriado
    E selecione uma a data inicial
    E selecione uma data final que contenha feriado cadastrado
    Quando clicar no botao "Filtrar"
    Entao na tela abaixo serao exibidos todos os registro encontrados
    Quando clicar no botao "Limpar Filtros"
    Entao os campos de filtro serao limpos


