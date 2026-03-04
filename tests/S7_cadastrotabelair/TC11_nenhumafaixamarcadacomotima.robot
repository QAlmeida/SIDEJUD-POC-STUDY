*** Settings ***
Documentation       Suite S7.11 - Nao indicar nenhuma faixa como ultima
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC11 Validacao Nenhuma Faixa como Ultima
    [Documentation]    Verifica validacao quando nenhuma faixa e marcada como ultima
    [Tags]    cadastro    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja preenchendo o cadastro de tabela regressiva
    E nao marcar nenhuma faixa como ultima
    Quando tentar gravar o cadastro
    Entao sera exibida mensagem de erro obrigatorio
    E o sistema nao permitira salvar o cadastro



