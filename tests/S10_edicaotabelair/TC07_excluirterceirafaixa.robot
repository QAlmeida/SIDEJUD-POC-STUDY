*** Settings ***
Documentation       Suite S10.07 - Excluir linha de faixa - sendo a terceira faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC07 Excluir Terceira Faixa
    [Documentation]    Verifica exclusao da terceira faixa
    [Tags]    edicao    tabelair    funcional    exclusao
    
    Dado que o usuario realize o login valido
    E esteja na tela de edicao com terceira faixa
    Quando clicar no botao Excluir da terceira faixa
    Entao a terceira faixa sera removida
    E as demais faixas permanecerao intactas



