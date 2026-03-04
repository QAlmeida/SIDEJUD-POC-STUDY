*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Filtrar lista - data final menor que inicial
    [Documentation]    validar comportamento quando data final e menor que a data inicial
    [Tags]    pesquisa    negativo

    Dado que o usuario esteja na tela de feriado
    E selecione uma a data inicial
    E selecione uma a data final anterior a data inicial
    Quando selecionar o botao "Filtrar"
    Entao sera exibida a mensagem de erro "O periodo nao pode ter data inicial maior que a data final"


