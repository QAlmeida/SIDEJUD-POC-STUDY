*** Settings ***
Documentation       Suite S7.09 - Excluir linha de faixa - a partir da quarta faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC09 Excluir Quarta Faixa ou Maior
    [Documentation]    Verifica se e possivel excluir faixas a partir da quarta
    [Tags]    cadastro    tabelair    funcional    exclusao
    
    Dado que o usuario realize o login valido
    E esteja na tela com quatro ou mais faixas
    Quando clicar no botao Excluir da quarta faixa ou superior
    Entao a faixa selecionada sera removida do formulario
    E as demais faixas permanecerao intactas



