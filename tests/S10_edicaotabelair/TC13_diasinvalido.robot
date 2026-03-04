*** Settings ***
Documentation       Suite S10.13 - Informar quantidade de dias inicial da faixa com valor invalido
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC13 Validacao Dias Invalido
    [Documentation]    Verifica validacao de dias com valor invalido
    [Tags]    edicao    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja editando uma tabela
    Quando informar dias com valor invalido
    Entao sera exibida mensagem de erro
    E o campo sera marcado como invalido



