*** Settings ***
Documentation       Suite S8.08 - Cadastrar nova tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC08 Navegar Para Cadastro de Nova Tabela
    [Documentation]    Verifica navegacao para cadastro de nova tabela
    [Tags]    pesquisa    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa de tabelas regressivas
    Quando clicar no botao Cadastrar Nova Tabela
    Entao sera redirecionado para tela de cadastro
    E a tela sera exibida vazia pronta para novo cadastro



