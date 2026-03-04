*** Settings ***
Documentation       Suite S10.05 - Marcar a opcao "ultima faixa" - a partir da terceira faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC05 Marcar Ultima Faixa Terceira
    [Documentation]    Verifica marcacao de ultima faixa a partir da terceira
    [Tags]    edicao    tabelair    funcional    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela de edicao
    Quando marcar o checkbox "ultima faixa" de faixa a partir da terceira
    Entao a opcao sera marcada
    E a faixa sera sinalizada como ultima



