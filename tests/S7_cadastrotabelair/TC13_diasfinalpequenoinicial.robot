*** Settings ***
Documentation       Suite S7.13 - Informar quantidade de dias final menor ou igual a quantidade de dias inicial da faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC13 Validacao Dias Final Menor que Inicial
    [Documentation]    Verifica validacao quando dias final e menor ou igual a dias inicial
    [Tags]    cadastro    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja preenchendo o cadastro de tabela regressiva
    Quando informar quantidade de dias final menor ou igual a inicial
    Entao sera exibida mensagem de erro
    E o campo sera marcado como invalido



