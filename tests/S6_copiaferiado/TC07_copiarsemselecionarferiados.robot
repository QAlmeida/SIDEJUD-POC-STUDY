*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/copiaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Copiar feriados sem selecionar feriados
    [Documentation]    Copiar feriados sem selecionar feriados
    [Tags]    copia    negativo

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no botao Copiar Feriados
    Entao sera exibida a tela de copia de feriados
    Quando selecionar o ano de origem
    Quando selecionar o ano de destino
    E nao selecionar nenhum feriado da lista
    E clicar no botao SALVAR
    Entao sera exibida mensagem de erro: selecionar pelo menos um feriado



