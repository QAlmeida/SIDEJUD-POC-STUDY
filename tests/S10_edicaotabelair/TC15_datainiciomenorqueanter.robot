*** Settings ***
Documentation       Suite S10.15 - Informar data de inicio da vigencia igual ou menor do que a data de inicio da tabela anterior
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC15 Validacao Data Inicio Tabela Anterior
    [Documentation]    Verifica validacao de data igual ou menor a tabela anterior
    [Tags]    edicao    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E existam tabelas anteriores cadastradas
    E esteja editando uma tabela
    Quando informar data inicio igual ou menor a anterior
    Entao sera exibida mensagem de erro



