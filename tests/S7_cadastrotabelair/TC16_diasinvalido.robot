*** Settings ***
Documentation       Suite S7.16 - Informar a quantidade de dias inicial da faixa com valor invalido
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC16 Validacao Dias com Valor Invalido
    [Documentation]    Verifica validacao de quantidade de dias com valor invalido
    [Tags]    cadastro    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela de cadastro de tabela regressiva
    Quando informar quantidade de dias com valor invalido
    Entao sera exibida mensagem de erro
    E o campo sera marcado como invalido



