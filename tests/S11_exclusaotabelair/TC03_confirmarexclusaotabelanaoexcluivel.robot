*** Settings ***
Documentation       Suite S11.03 - Confirmar a exclusao da tabela regressiva do IR - tabela que nao pode ser excluida
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/exclusaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC03 Confirmar Exclusao Tabela Nao Excluivel
    [Documentation]    Verifica exclusao de tabela que nao pode ser excluida
    [Tags]    exclusao    tabelair    funcional    negativo
    
    Dado que o usuario realize o login valido
    E esteja excluindo uma tabela que nao pode ser removida
    Quando confirmar a exclusao
    Entao sera exibida mensagem de erro
    E a tabela permanecera no sistema



