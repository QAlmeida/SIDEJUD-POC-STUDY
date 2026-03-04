*** Settings ***
Documentation       Suite S10.14 - Informar data de inicio da vigencia maior do que a data de termino da vigencia
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC14 Validacao Data Inicio Maior que Termino
    [Documentation]    Verifica validacao de datas de vigencia
    [Tags]    edicao    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja editando uma tabela
    Quando informar data inicio maior que data termino
    Entao sera exibida mensagem de erro
    E o campos serao marcados como invalidos



