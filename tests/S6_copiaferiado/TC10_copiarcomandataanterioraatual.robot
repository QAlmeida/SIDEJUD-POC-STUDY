*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/copiaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Copiar feriados com ano de destino menor ou igual ao ano de origem
    [Documentation]    Valida que o sistema rejeita cópia quando o ano de destino é menor ou igual ao ano de origem (cenário negativo)
    [Tags]    copia    negativo

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no botao Copiar Feriados
    Entao sera exibida a tela de copia de feriados
    Quando selecionar o ano de origem
    Entao os feriados do ano selecionado serao listados para selecao
    Quando selecionar ano de destino menor ou igual ao ano de origem
    E marcar alguns feriados da lista
    E clicar no botao SALVAR
    Entao sera exibida mensagem de erro informando que ano de destino deve ser maior que ano de origem



