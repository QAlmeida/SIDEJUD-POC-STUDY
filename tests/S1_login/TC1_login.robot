*** Settings ***    
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/csv_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases **
Abertura da Pagina Web Sidejud
    [Documentation]    Abrir a pagina web
    [Tags]    login    smoke

    Entao sera exibida a pagina Sidejud 

Login valido efetuado
    [Documentation]    Realizar login valido
    [Tags]    login    smoke

    E clique no campo CPF/CNPJ
    Quando digitar o numero do documento valido
    E digitar a senha correta
    E clicar no botao entrar
    Entao sera exibida a pagina com o texto "Bem vindo(a)"

