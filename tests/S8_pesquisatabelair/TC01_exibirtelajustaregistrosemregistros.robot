*** Settings ***
Documentation       Suite S8.01 - Exibir tela de pesquisa de tabelas regressivas do IR - Nenhum registro
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC01 Exibir Tela Pesquisa Sem Registros
    [Documentation]    Verifica exibicao da tela de pesquisa quando nao ha registros
    [Tags]    pesquisa    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    Quando navegar para a tela de pesquisa de tabelas regressivas
    E o sistema nao houver registros cadastrados
    Entao sera exibida a tela de pesquisa vazia
    E sera exibida mensagem "Nenhum registro localizado"



