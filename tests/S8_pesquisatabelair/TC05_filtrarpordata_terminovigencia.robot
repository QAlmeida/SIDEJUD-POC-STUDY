*** Settings ***
Documentation       Suite S8.05 - Filtrar pela data de termino da vigencia
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC05 Filtrar Por Data Termino Vigencia
    [Documentation]    Verifica filtro pela data de termino da vigencia
    [Tags]    pesquisa    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa de tabelas regressivas
    Quando informar data de termino da vigencia
    Entao o sistema filtrara as tabelas pela data informada
    E apenas tabelas ate essa data serao exibidas



