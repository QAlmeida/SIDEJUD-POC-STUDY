*** Settings ***
Documentation       Suite S8.06 - Informar a data de inicio da vigencia maior que a data de termino da vigencia
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC06 Validacao Data Inicio Maior que Termino
    [Documentation]    Verifica validacao quando data inicio e maior que data termino
    [Tags]    pesquisa    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa de tabelas regressivas
    Quando informar data de inicio maior que data de termino
    Entao sera exibida mensagem de erro
    E o filtro nao sera aplicado



