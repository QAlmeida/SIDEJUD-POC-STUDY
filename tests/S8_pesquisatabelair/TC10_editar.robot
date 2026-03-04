*** Settings ***
Documentation       Suite S8.10 - Editar tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC10 Editar Tabela Regressiva
    [Documentation]    Verifica navegacao para edicao de uma tabela
    [Tags]    pesquisa    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa com registros
    Quando clicar no botao Editar de uma tabela
    Entao sera redirecionado para tela de edicao
    E o formulario sera populado com dados da tabela



