*** Settings ***
Documentation       Suite S7.10 - A segunda faixa nao foi adicionada
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC10 Validacao Segunda Faixa Nao Adicionada
    [Documentation]    Verifica validacao quando segunda faixa nao foi adicionada
    [Tags]    cadastro    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E esteja na tela de cadastro de tabela regressiva do IR
    Quando tentar gravar sem adicionar a segunda faixa
    Entao sera exibida mensagem de erro
    E o sistema nao permitira salvar o cadastro



