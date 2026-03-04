*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/telacadastroferiado_keywords.robot
Resource    ../../keywords/telacadastroferiadosemdescricao_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Cadastrar feriado com data anterior
    [Documentation]    cadastrar feriado usando data anterior a atual (deve falhar)
    [Tags]    cadastro    negativo

    Dado que o usuario logado clique no botao NOVO
    E selecionar a data para o feriado anterior a atual
    E colocar um nome para o feriado
    E clicar em SALVAR
    Entao a aplicacao nao permitira a selecao da data anterior


