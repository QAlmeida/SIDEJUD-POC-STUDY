*** Settings ***
Documentation       Suite S8.07 - Limpar filtros
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC07 Limpar Filtros
    [Documentation]    Verifica limpeza dos filtros aplicados
    [Tags]    pesquisa    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa com filtros aplicados
    Quando clicar no botao Limpar Filtros
    Entao todos os filtros serao removidos
    E a lista completa de tabelas sera exibida novamente



