*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/copiaferiado_keywords.robot
Resource    ../../keywords/telacadastroferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Alterar ano de origem selecionado � Ano possui feriado
    [Documentation]    Alterar ano de origem selecionado � Ano possui feriado
    [Tags]    copia    positivo

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no botao Copiar Feriados
    Entao sera exibida a tela de copia de feriados
    Quando selecionar o ano de origem
    Entao os feriados do ano selecionado serao listados para selecao
    Quando alterar o ano de origem
    Entao a lista de feriados sera atualizada
    Entao os feriados do ano selecionado serao listados para selecao



