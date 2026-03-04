*** Settings ***
Documentation       Suite S10.02 - Desmarcar a opcao "ultima faixa" da segunda faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC02 Desmarcar Ultima Faixa Segunda
    [Documentation]    Verifica desmarcacao de ultima faixa na segunda faixa
    [Tags]    edicao    tabelair    funcional    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela de edicao com segunda faixa marcada
    Quando desmarcar o checkbox "ultima faixa" da segunda faixa
    Entao a opcao sera desmarcada
    E a segunda faixa deixara de ser sinalizada como ultima



