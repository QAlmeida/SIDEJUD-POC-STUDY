*** Settings ***
Documentation       Suite S7.15 - Informar quantidade de dias inicial da ultima faixa diferente da quantidade de dias final da penultima faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC15 Validacao Dias Inicial Ultima Faixa Diferente
    [Documentation]    Verifica validacao de continuidade entre faixas
    [Tags]    cadastro    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja preenchendo multiplas faixas
    Quando informar dias inicial da ultima faixa diferente de dias final da penultima
    Entao sera exibida mensagem de erro
    E indicara a discrepancia entre as faixas



