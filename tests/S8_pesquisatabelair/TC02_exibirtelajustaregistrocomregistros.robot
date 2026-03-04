*** Settings ***
Documentation       Suite S8.02 - Exibir tela de pesquisa de tabelas regressivas do IR - Pelo menos um registro
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC02 Exibir Tela Pesquisa Com Registros
    [Documentation]    Verifica exibicao da tela de pesquisa quando ha registros cadastrados
    [Tags]    pesquisa    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E existam tabelas regressivas cadastradas
    Quando navegar para a tela de pesquisa
    Entao sera exibida a tela com lista de tabelas
    E os registros serao listados em tabela



