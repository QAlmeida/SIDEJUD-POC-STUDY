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
Cadastrar feriado com sucesso
    [Documentation]    cadastro de feriado com fluxo feliz (deve ter sucesso)
    [Tags]    cadastro    positivo

    Dado que o usuario logado clique no botao NOVO
    E selecionar uma data para o feriado
    E colocar um nome para o feriado
    E clicar em SALVAR
    Entao o feriado sera cadastrado com sucesso
    E a aplicacao exibira a mensagem "FERIADO CADASTRADO COM SUCESSO"


