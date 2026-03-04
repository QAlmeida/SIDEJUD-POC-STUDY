*** Settings ***
Documentation       Suite S10.12 - Informar quantidade de dias inicial da ultima faixa diferente da quantidade de dias final da penultima faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/edicaotabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC12 Validacao Continuidade Faixas
    [Documentation]    Verifica validacao de continuidade entre faixas
    [Tags]    edicao    tabelair    negativo    validacao
    
    Dado que o usuario realize o login valido
    E esteja editando uma tabela com multiplas faixas
    Quando informar dias inicial da ultima diferente da final anterior
    Entao sera exibida mensagem de erro de continuidade
    E indicara a faixa com problema



