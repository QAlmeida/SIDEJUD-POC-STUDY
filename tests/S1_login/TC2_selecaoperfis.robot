*** Settings ***    
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/csv_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases **   
Selecionar perfil
    [Documentation]    Selecionar perfil de acesso
    [Tags]    login    funcional

      Dado que o usuario realize o login valido
      Quando clicar em ADMINISTRADOR
      E selecionar Tribunal De Justica Do Estado De Minas Gerais
      E clicar no botao CONFIRMAR
      Entao sera exibida a tela com o titulo da guia  



