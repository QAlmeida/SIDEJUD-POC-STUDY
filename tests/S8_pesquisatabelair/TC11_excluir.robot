*** Settings ***
Documentation       Suite S8.11 - Excluir tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC11 Excluir Tabela Regressiva
    [Documentation]    Verifica exclusao de uma tabela regressiva
    [Tags]    pesquisa    tabelair    funcional    exclusao
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa com registros
    Quando clicar no botao Excluir de uma tabela
    Entao sera exibida mensagem de confirmacao
    E apos confirmar a tabela sera removida do sistema



