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
Cadastrar feriado que ja existe
    [Documentation]    tentar cadastrar um feriado ja existente (deve validar mensagem de conflito)
    [Tags]    cadastro    negativo

    Dado que o usuario logado clique no botao NOVO
    E selecionar uma data para o feriado ja cadastrada
    E colocar um nome para o feriado
    E clicar em SALVAR
    Entao o feriado naosera cadastrado
    E a aplicacao exibira a mensagem "Ja CADASTRADO"


