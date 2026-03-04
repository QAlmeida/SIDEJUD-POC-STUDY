*** Settings ***
Documentation       Suite S10.11 - Informar quantidade de dias final menor ou igual a quantidade de dias inicial da faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC11 Validacao Dias Final Pequeno
    [Documentation]    Verifica validacao de dias final menor ou igual a inicial
    [Tags]    edicao    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja editando uma tabela
    Quando informar dias final menor ou igual a inicial
    Entao sera exibida mensagem de erro
    E o campo sera marcado como invalido



