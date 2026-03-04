*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/detalhamentoferiado_keywords.robot
Resource    ../../keywords/telacadastroferiado_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Excluir feriado bancario pela tela de detalhar
    [Documentation]    Excluir um feriado bancario pela tela de detalhamento
    [Tags]    detalhamento    exclusao    feriado-bancario

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de pesquisa de feriados
    Dado que o usuario esteja na tela de detalhamento do feriado
    E o feriado possa ser excluido
    Quando clicar no botao Excluir no detalhamento
    Entao sera exibida mensagem de confirmacao
    E apos confirmar o feriado sera excluido



