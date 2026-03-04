*** Settings ***    
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/csv_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/telacadastroferiado_keywords.robot



Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases **   
 # Pre-requisito: Usuario ja autenticado
 Abrir tela de cadastro de feriado
    [Documentation]    Abrir tela de cadastro de feriado
    [Tags]    cadastro    funcional

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de pesquisa de feriados






