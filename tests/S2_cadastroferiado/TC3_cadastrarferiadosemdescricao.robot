*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/telacadastroferiado_keywords.robot
Resource    ../../keywords/telacadastroferiadosemdescricao_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Cadastrar feriado nao informando campos obrigatorios - Descricao
    [Documentation]    Validar campo obrigatorio descricao ao cadastrar feriado
    [Tags]    cadastro    negativo    validacao
    
    Dado que o usuario logado clique no botao NOVO
    E preencher a data do feriado
    E clicar no campo DESCRICAO sem preencher
    E clicar em SALVAR
    Entao a tela exibira a mensagem "Campo obrigatorio."


