*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/telacadastroferiado_keywords.robot
Resource    ../../keywords/edicaoferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Alterar feriado com data anterior a atual
    [Documentation]    validar que nao e possivel alterar para uma data anterior a atual
    [Tags]    edicao    negativo

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no icone de editar de um feriado da lista
    E alterar a data do feriado para uma data anterior a atual
    E clicar no botao SALVAR da edicao
    Entao sera exibida mensagem de erro sobre data invalida
    E o feriado nao sera alterado



