*** Settings ***
Documentation       Suite S7.08 - Excluir linha de faixa - sendo a terceira faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC08 Excluir Terceira Faixa
    [Documentation]    Verifica se e possivel excluir a terceira faixa do cadastro
    [Tags]    cadastro    tabelair    funcional    exclusao
    
    Dado que o usuario realize o login valido
    E esteja na tela com multiplas faixas incluindo terceira
    Quando clicar no botao Excluir da terceira faixa
    Entao a terceira faixa sera removida do formulario
    E as demais faixas permanecerao intactas



