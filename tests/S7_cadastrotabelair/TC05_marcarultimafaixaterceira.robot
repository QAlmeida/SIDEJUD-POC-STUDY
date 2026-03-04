*** Settings ***
Documentation       Suite S7.05 - Marcar a opcao "ultima faixa" - A partir da terceira faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC05 Marcar Ultima Faixa a Partir da Terceira
    [Documentation]    Verifica se e possivel marcar a opcao "ultima faixa" a partir da terceira faixa
    [Tags]    cadastro    tabelair    funcional    validacao
    
    Dado que o usuario realize o login valido
    E esteja na tela com multiplas faixas adicionadas
    Quando marcar o checkbox "ultima faixa" da terceira faixa ou superior
    Entao a opcao sera marcada com sucesso
    E a faixa selecionada sera sinalizada como ultima



