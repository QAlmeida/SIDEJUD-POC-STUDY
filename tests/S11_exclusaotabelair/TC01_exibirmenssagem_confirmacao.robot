*** Settings ***
Documentation       Suite S11.01 - Exibir mensagem para confirmacao da exclusao da tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/exclusaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC01 Exibir Mensagem Confirmacao Exclusao
    [Documentation]    Verifica exibicao da mensagem de confirmacao para exclusao
    [Tags]    exclusao    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa ou detalhamento de tabelas
    Quando clicar no botao Excluir de uma tabela
    Entao sera exibida mensagem de confirmacao
    E pedira confirmacao antes de excluir



