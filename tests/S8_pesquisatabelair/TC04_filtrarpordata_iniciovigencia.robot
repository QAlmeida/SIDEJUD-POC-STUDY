*** Settings ***
Documentation       Suite S8.04 - Filtrar pela data de inicio da vigencia
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC04 Filtrar Por Data Inicio Vigencia
    [Documentation]    Verifica filtro pela data de inicio da vigencia
    [Tags]    pesquisa    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa de tabelas regressivas
    Quando informar data de inicio da vigencia
    Entao o sistema filtrara as tabelas pela data informada
    E apenas tabelas a partir dessa data serao exibidas



