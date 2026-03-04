*** Settings ***
Documentation       Suite S7.14 - Informar data de inicio da vigencia igual ou menor do que a data de inicio da ultima tabela inserida
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC14 Validacao Data Vigencia Menor que Anterior
    [Documentation]    Verifica validacao de data de vigencia menor que tabela anterior
    [Tags]    cadastro    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E existam tabelas anteriores cadastradas
    Quando informar data de inicio igual ou menor a ultima tabela
    Entao sera exibida mensagem de erro
    E o sistema nao permitira prosseguir



