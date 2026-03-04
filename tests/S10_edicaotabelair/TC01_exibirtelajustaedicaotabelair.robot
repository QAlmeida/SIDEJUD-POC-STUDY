*** Settings ***
Documentation       Suite S10.01 - Exibir tela de edicao de tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC01 Exibir Tela Edicao
    [Documentation]    Verifica exibicao da tela de edicao de tabela regressiva
    [Tags]    edicao    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    Quando navegar para editar uma tabela regressiva
    Entao sera exibida a tela de edicao
    E o formulario sera populado com dados atuais da tabela



