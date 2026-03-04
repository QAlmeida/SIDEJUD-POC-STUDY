*** Settings ***
Documentation       Suite S7.04 - Marcar a opcao "ultima faixa" da segunda faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC04 Marcar Ultima Faixa da Segunda Faixa
    [Documentation]    Verifica se e possivel marcar a opcao "ultima faixa" da segunda faixa
    [Tags]    cadastro    tabelair    funcional    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela de cadastro com segunda faixa adicionada
    Quando marcar o checkbox "ultima faixa" da segunda faixa
    Entao a opcao sera marcada com sucesso
    E a segunda faixa sera sinalizada como ultima



