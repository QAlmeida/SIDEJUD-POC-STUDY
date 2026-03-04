*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Copiar feriado
    [Documentation]    acao de copiar um feriado para outro registro/contexto
    [Tags]    pesquisa    funcional

    Dado que o usuario esteja na tela de feriado
    Dado que o usuario logado clique no botao "Copiar feriados"
    E selecione ano de origem e ano de destino
    Quando selecionar o botao "Salvar"
    Entao os feriados serao copiados para o ano de destino
    E sera exibida a mensagem "Cadastro realizado com sucesso"


