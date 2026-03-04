*** Settings ***
Documentation       Suite S11.04 - Confirmar a exclusao da tabela regressiva do IR - tabela pode ser excluida
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/exclusaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC04 Confirmar Exclusao Tabela Excluivel
    [Documentation]    Verifica exclusao bem-sucedida de tabela que pode ser removida
    [Tags]    exclusao    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja excluindo uma tabela que pode ser removida
    Quando confirmar a exclusao
    Entao a tabela sera removida do sistema
    E sera exibida mensagem de sucesso



