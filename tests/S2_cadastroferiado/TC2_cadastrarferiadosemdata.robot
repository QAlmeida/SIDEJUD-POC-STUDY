*** Settings ***    
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/csv_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/telacadastroferiado_keywords.robot





Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases **   

Cadastrar feriado nao informando campos obrigatorios - Data
    [Documentation]    Cadastrar feriado sem informar data (validacao de campo obrigatorio)
    [Tags]    cadastro    negativo

    Dado que o usuario logado clique no botao NOVO
    E clique no campo DESCRICAO DO FERIADO
    Quando escrever um nome para o feriado
    E clicar no botao SALVAR do cadastro
    Entao sera exibida a mensagem "Campo obrigatorio."



