*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/copiaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Feriado ja existente no sistema
    [Documentation]    Valida que ao copiar feriados ja existentes no ano de destino,
    ...    o sistema exibe alerta e permite confirmar ou cancelar a operacao.
    ...    Teste tenta usar anos com dados historicos disponiveis.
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
    E marcar alguns feriados da lista
    E clicar no botao SALVAR
    Entao sera exibido alerta de feriados ja existentes e clicar OK



