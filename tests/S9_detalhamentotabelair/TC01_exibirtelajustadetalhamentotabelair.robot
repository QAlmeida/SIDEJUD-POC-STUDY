*** Settings ***
Documentation       Suite S9.01 - Exibir tela para detalhar tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/detalhamentotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC01 Exibir Tela Detalhamento
    [Documentation]    Verifica exibicao da tela de detalhamento de tabela regressiva
    [Tags]    detalhamento    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa de tabelas regressivas
    Quando navegar para detalhar uma tabela
    Entao sera exibida a tela com detalhes completos
    E todas as faixas serao listadas com seus valores



