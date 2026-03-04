*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/copiaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Copiar feriados com sucesso
    [Documentation]    Realiza cópia de feriados com sucesso selecionando ano de origem e ano de destino subsequente (cenário positivo)
    [Tags]    copia    positivo

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no botao Copiar Feriados
    Entao sera exibida a tela de copia de feriados
    Quando selecionar ano de origem e destino subsequente para copia com sucesso
    E marcar alguns feriados da lista
    E clicar no botao SALVAR
    E confirmar no modal de confirmacao se exibido
    Entao sera exibida mensagem de cadastro realizado com sucesso



