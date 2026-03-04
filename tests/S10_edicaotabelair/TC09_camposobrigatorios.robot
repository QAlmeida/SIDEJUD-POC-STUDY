*** Settings ***
Documentation       Suite S10.09 - Campos obrigatorios nao foram informados
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC09 Validacao Campos Obrigatorios
    [Documentation]    Verifica validacao de campos obrigatorios na edicao
    [Tags]    edicao    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela de edicao
    Quando limpar campos obrigatorios
    E tentar gravar a edicao
    Entao sera exibida mensagem de erro para campos obrigatorios



