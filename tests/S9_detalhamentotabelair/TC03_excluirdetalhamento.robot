*** Settings ***
Documentation       Suite S9.03 - Excluir tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/detalhamentotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC03 Excluir da Tela de Detalhamento
    [Documentation]    Verifica exclusao a partir da tela de detalhamento
    [Tags]    detalhamento    tabelair    funcional    exclusao
    
    Dado que o usuario realize o login valido
    E esteja na tela de detalhamento de uma tabela
    Quando clicar no botao Excluir
    Entao sera exibida mensagem de confirmacao
    E apos confirmar a tabela sera removida do sistema



