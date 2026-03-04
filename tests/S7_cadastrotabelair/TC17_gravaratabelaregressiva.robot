*** Settings ***
Documentation       Suite S7.17 - Gravar tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC17 Gravar Tabela Regressiva com Sucesso
    [Documentation]    Verifica se a tabela regressiva do IR e gravada com sucesso
    [Tags]    cadastro    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja preenchendo o cadastro corretamente
    Quando clicar no botao Gravar
    Entao a tabela regressiva sera salva no sistema
    E sera exibida mensagem de sucesso



