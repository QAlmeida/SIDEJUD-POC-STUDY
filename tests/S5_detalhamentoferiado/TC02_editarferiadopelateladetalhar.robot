*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/detalhamentoferiado_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot
Resource    ../../keywords/edicaoferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Editar feriado pela tela de detalhar
    [Documentation]    Editar um feriado pela tela de detalhamento
    [Tags]    detalhamento    edicao    funcional

    Dado que o usuario esteja na tela de feriado
    E role a tela para baixo
    E escolha um feriado da lista
    Quando clicar no icone OLHO (botao detalhar)
    Entao sera exibida a tela de detalhamento do feriado
    Quando clicar no botao Editar no detalhamento
    Quando alterar a descricao do feriado
    E clicar no botao SALVAR da edicao
    Entao o feriado sera atualizado com sucesso



