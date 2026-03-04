*** Settings ***
Documentation       Suite S7.01 - Exibir tela de cadastro de tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource            ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../keywords/telacadastroferiado_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases***
TC01 Exibir Tela de Cadastro de Tabela Regressiva do IR
    [Documentation]    Verifica se a tela de cadastro de tabela regressiva do IR e exibida corretamente
    [Tags]    cadastro    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegar para tabelas regressivas IR
    Entao sera exibida a tela com o titulo    Pesquisar tabelas regressivas IR
    E o botao estara visivel    Novo
  



