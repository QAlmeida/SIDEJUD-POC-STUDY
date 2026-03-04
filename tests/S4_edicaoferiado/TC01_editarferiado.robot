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
Editar feriado
    [Documentation]    editar um feriado existente e validar alteracoes
    [Tags]    edicao    funcional

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no icone de editar de um feriado da lista
    Entao sera redirecionado para a tela de edicao do feriado
    E o formulario sera exibido com os dados do feriado selecionado
    Quando alterar a descricao do feriado
    E clicar no botao SALVAR da edicao
    Entao o feriado sera atualizado com sucesso



