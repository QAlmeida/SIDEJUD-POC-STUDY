*** Settings ***
Documentation       Suite S10.10 - Nao indicar nenhuma faixa como ultima
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC10 Validacao Nenhuma Faixa como Ultima
    [Documentation]    Verifica validacao quando nenhuma faixa e marcada como ultima
    [Tags]    edicao    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela de edicao
    Quando desmarcar todas as opcoes "ultima faixa"
    E tentar gravar a edicao
    Entao sera exibida mensagem de erro obrigatorio



