*** Settings ***
Documentation       Suite S10.08 - Excluir linha de faixa - a partir da quarta faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC08 Excluir Quarta Faixa ou Maior
    [Documentation]    Verifica exclusao a partir da quarta faixa
    [Tags]    edicao    tabelair    funcional    exclusao
    
    Dado que o usuario realize o login valido
    E esteja na tela de edicao com quatro ou mais faixas
    Quando clicar no botao Excluir de faixa a partir da quarta
    Entao a faixa sera removida
    E as demais faixas permanecerao intactas



