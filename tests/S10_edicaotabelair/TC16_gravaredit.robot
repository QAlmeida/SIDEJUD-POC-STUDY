*** Settings ***
Documentation       Suite S10.16 - Gravar tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC16 Gravar Edicao Tabela
    [Documentation]    Verifica gravacao de edicao de tabela regressiva
    [Tags]    edicao    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja editando uma tabela corretamente
    Quando clicar no botao Gravar
    Entao a tabela sera atualizada no sistema
    E sera exibida mensagem de sucesso



