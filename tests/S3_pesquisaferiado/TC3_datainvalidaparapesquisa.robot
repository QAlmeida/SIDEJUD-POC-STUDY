*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Data invalida para pesquisa
    [Documentation]    validar comportamento quando data invalida e informada na pesquisa
    [Tags]    pesquisa    negativo

    Dado que o usuario esteja na tela de feriado
    E cole no campo data inicial "35/12/2025"
    Quando clicar de data final
    Entao a data invalida desaparecera do campo


