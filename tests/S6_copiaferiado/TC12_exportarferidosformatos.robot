*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/copiaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Exportar feriados em PDF, EXCELL e CSV
    [Documentation]    Exportar feriados em PDF, EXCELL e CSV
    [Tags]    copia    exportacao    funcional

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de listagem de feriados
    Quando clicar no botao PDF
    Quando clicar no botao EXCELL
    Quando clicar no botao CSV
    Entao os arquivos de exportacao serao gerados



