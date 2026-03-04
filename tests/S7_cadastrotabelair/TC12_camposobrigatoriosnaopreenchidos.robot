*** Settings ***
Documentation       Suite S7.12 - Campos obrigatorios nao foram informados
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC12 Validacao Campos Obrigatorios
    [Documentation]    Verifica validacao de campos obrigatorios nao preenchidos
    [Tags]    cadastro    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela de cadastro de tabela regressiva
    Quando tentar gravar sem preencher campos obrigatorios
    Entao sera exibida mensagem de erro para cada campo obrigatorio
    E os campos em erro serao destacados visualmente



