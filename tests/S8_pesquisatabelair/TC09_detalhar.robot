*** Settings ***
Documentation       Suite S8.09 - Detalhar tabela regressiva do IR
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisatabelair_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC09 Detalhar Tabela Regressiva
    [Documentation]    Verifica visualizacao de detalhes de uma tabela
    [Tags]    pesquisa    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    E esteja na tela de pesquisa com registros
    Quando clicar no botao Detalhar de uma tabela
    Entao sera exibida a tela com detalhes da tabela
    E todas as faixas e valores serao visiveis



