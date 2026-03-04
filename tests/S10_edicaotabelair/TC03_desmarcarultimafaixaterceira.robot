*** Settings ***
Documentation       Suite S10.03 - Desmarcar a opcao "ultima faixa" - a partir da terceira faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC03 Desmarcar Ultima Faixa Terceira
    [Documentation]    Verifica desmarcacao de ultima faixa a partir da terceira
    [Tags]    edicao    tabelair    funcional    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela de edicao com terceira faixa ou superior marcada
    Quando desmarcar o checkbox "ultima faixa"
    Entao a opcao sera desmarcada
    E a faixa deixara de ser sinalizada como ultima



