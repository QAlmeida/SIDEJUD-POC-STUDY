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
Alterar feriado sem informar campos obrigatorios
    [Documentation]    validar erros quando campos obrigatorios nao sao preenchidos na edicao
    [Tags]    edicao    negativo

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no icone de editar de um feriado da lista
    E limpar o campo de descricao do feriado
    E clicar no botao SALVAR da edicao
    Entao sera exibida mensagem de erro indicando campo obrigatorio
    E o feriado nao sera alterado



