*** Settings ***
Documentation       Suite S11.02 - Nao confirmar a exclusao da tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/exclusaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC02 Nao Confirmar Exclusao
    [Documentation]    Verifica comportamento quando usuario nao confirma exclusao
    [Tags]    exclusao    tabelair    funcional    negativo
    
    Dado que o usuario realize o login valido
    E seja exibida a mensagem de confirmacao de exclusao
    Quando clicar no botao Cancelar ou Nao
    Entao a exclusao sera cancelada
    E a tabela permanecera no sistema



