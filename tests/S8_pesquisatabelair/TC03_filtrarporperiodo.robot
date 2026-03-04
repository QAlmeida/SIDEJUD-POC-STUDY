*** Settings ***
Documentation       Suite S8.03 - Filtrar por periodo
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC03 Filtrar Por Periodo
    [Documentation]    Verifica filtro de tabelas por periodo
    [Tags]    pesquisa    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa de tabelas regressivas
    Quando informar periodo de pesquisa
    Entao o sistema filtrara as tabelas pelo periodo
    E apenas tabelas no periodo serao exibidas



