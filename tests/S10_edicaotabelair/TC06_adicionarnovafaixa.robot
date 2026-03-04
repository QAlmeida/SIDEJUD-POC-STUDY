*** Settings ***
Documentation       Suite S10.06 - Adicionar uma linha para cadastro de nova faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC06 Adicionar Nova Faixa
    [Documentation]    Verifica adicao de nova faixa na edicao
    [Tags]    edicao    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de edicao de tabela
    Quando clicar no botao Adicionar Faixa
    Entao uma nova linha sera adicionada
    E sera possivel preencher dados da nova faixa



