*** Settings ***
Documentation       Suite S9.02 - Editar tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/detalhamentotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC02 Editar da Tela de Detalhamento
    [Documentation]    Verifica navegacao para edicao a partir da tela de detalhamento
    [Tags]    detalhamento    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de detalhamento de uma tabela
    Quando clicar no botao Editar
    Entao sera redirecionado para tela de edicao
    E o formulario sera populado com dados atuais



