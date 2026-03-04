*** Settings ***
Documentation       Suite S7.07 - Desmarcar a opcao "ultima faixa" a partir da terceira faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC07 Desmarcar Ultima Faixa a Partir da Terceira
    [Documentation]    Verifica se e possivel desmarcar a opcao "ultima faixa" a partir da terceira faixa
    [Tags]    cadastro    tabelair    funcional    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela com faixa a partir da terceira marcada como ultima
    Quando desmarcar o checkbox "ultima faixa"
    Entao a opcao sera desmarcada com sucesso
    E a faixa deixara de ser sinalizada como ultima



