*** Settings ***
Documentation       Suite S7.06 - Desmarcar a opcao "ultima faixa" da segunda faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC06 Desmarcar Ultima Faixa da Segunda Faixa
    [Documentation]    Verifica se e possivel desmarcar a opcao "ultima faixa" da segunda faixa
    [Tags]    cadastro    tabelair    funcional    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela com a segunda faixa marcada como ultima
    Quando desmarcar o checkbox "ultima faixa" da segunda faixa
    Entao a opcao sera desmarcada com sucesso
    E a segunda faixa deixara de ser sinalizada como ultima



