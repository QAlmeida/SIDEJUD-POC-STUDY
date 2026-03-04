*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/copiaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Copiar feriados informando no ano de origem o mesmo ano de destino
    [Documentation]    Valida que ao selecionar o mesmo ano para origem e destino,
    ...    o sistema impede a operacao (validacao client-side ou mensagem de erro).
    [Tags]    copia    negativo

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no botao Copiar Feriados
    Entao sera exibida a tela de copia de feriados
    Quando selecionar o ano de origem o mesmo ano de destino
    E clicar no botao SALVAR
    Entao sera exibida mensagem de erro: anos devem ser diferentes



