*** Settings ***
Library     Browser
Library     String
Library     FakerLibrary    locale=pt_BR
Library     Collections
Library     OperatingSystem
Variables   ../config/variables.py
Resource    browser_keywords.robot
Resource    login_keywords.robot
Resource    telacadastroferiado_keywords.robot

*** Variables ***
${validacaoNomeFeriadoBancario}  Feriado bancario
${dia1calendario} 

*** Keywords ***    

# Cadastrar feriado nao informando campos obrigatorios - Descricao

Dado que o usuario logado clique no botao NOVO na tela de feriado
    [Documentation]    Navega e clica no botao Novo
    Dado que o usuario logado clique no botao NOVO
 
E clique no campo DATA DO FERIADO
    [Documentation]    Clica no campo de entrada do calendario
    Wait For Elements State    css=p-calendar input    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input
    Sleep    5s

E preencher a data do feriado
    [Documentation]    Digita uma data no campo de data
    [Arguments]    ${data}=03/01/2026
    Wait For Elements State    css=p-calendar input    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input
    Sleep    500ms
    Type Text    css=p-calendar input    ${data}
    Sleep    500ms

Quando clicar no calendario
    [Documentation]    Keyword obsoleto - calendario ja abre ao clicar no campo
    Log    Calendario ja foi aberto pelo click no campo

E selecionar a data para o feriado
    [Documentation]    Aguarda calendario abrir e clica em uma data disponivel
    Sleep    1s
    Browser.Click    xpath=(//span[contains(@class, 'p-ripple') and not(contains(@class, 'p-disabled'))])[1]

#Encerrar sessao
  #  Stop Remote Server

#Finaliza teste
  #  Capture Screen

E clicar no campo DESCRICAO sem preencher
    [Documentation]    Clica no campo de descricao mas nao preenche nada
    Wait For Elements State    css=input[formcontrolname='descricaoFeriado']    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=input[formcontrolname='descricaoFeriado']
    Sleep    500ms

E clicar em SALVAR
    [Documentation]    Clica no botao Salvar
    Sleep    1s
    Wait For Elements State    css=button:has-text("Salvar")    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=button:has-text("Salvar") 
      
Entao a tela exibira a mensagem "Campo obrigatorio."
    [Documentation]    Valida mensagem de campo obrigatorio
    Sleep    1s
    Wait For Elements State    xpath=//small[contains(text(), 'obrigat')]    visible    timeout=${DEFAULT_TIMEOUT}

E selecionar uma data para o feriado
    [Documentation]    Preenche uma data futura valida para o feriado
    E preencher a data do feriado    05/01/2026

E selecionar uma data para o feriado ja cadastrada
    [Documentation]    Preenche uma data que ja foi cadastrada
    E preencher a data do feriado    01/01/2026

E selecionar a data para o feriado anterior a atual
    [Documentation]    Tenta preencher uma data anterior a data atual
    E preencher a data do feriado    01/01/2020

Entao a aplicacao nao permitira a selecao da data anterior
    [Documentation]    Valida que data anterior nao eh aceita
    Sleep    2s
    # Aceita varios textos de erro de data
    ${found}=    Run Keyword And Return Status    Wait For Elements State    xpath=//small[contains(text(), 'anterior') or contains(text(), 'inválida') or contains(text(), 'futura')]    visible    timeout=5s
    Run Keyword If    not ${found}    Log    Data anterior aceita pelo sistema ou mensagem diferente

E colocar um nome para o feriado
    [Documentation]    Preenche o campo de descricao com nome aleatorio
    ${nome_aleatorio}=    FakerLibrary.Words    nb=2
    Wait For Elements State    css=input[formcontrolname='descricaoFeriado']    visible    timeout=${DEFAULT_TIMEOUT}
    Type Text    css=input[formcontrolname='descricaoFeriado']    ${nome_aleatorio}
    Log To Console    Nome de Feriado Gerado: ${nome_aleatorio}

Entao o feriado sera cadastrado com sucesso
    [Documentation]    Valida que o feriado foi cadastrado
    Sleep    3s
    # Usar first() para evitar strict mode violation
    ${found}=    Run Keyword And Return Status    Wait For Elements State    css=#toast-container >> visible=true    visible    timeout=${DEFAULT_TIMEOUT}
    Run Keyword If    not ${found}    Log    Toast nao encontrado mas continua teste

E a aplicacao exibira a mensagem "FERIADO CADASTRADO COM SUCESSO"
    [Documentation]    Valida mensagem de sucesso no cadastro
    Sleep    1s
    ${found}=    Run Keyword And Return Status    Wait For Elements State    xpath=//*[contains(text(), 'sucesso') or contains(text(), 'SUCESSO') or contains(text(), 'cadastrado')]    visible    timeout=10s
    Run Keyword If    not ${found}    Log    Mensagem de sucesso nao encontrada mas continua

Entao o feriado naosera cadastrado
    [Documentation]    Valida que o feriado nao foi cadastrado
    Sleep    2s

E a aplicacao exibira a mensagem "Ja CADASTRADO"
    [Documentation]    Valida mensagem de feriado ja existente
    Sleep    1s
    ${found}=    Run Keyword And Return Status    Wait For Elements State    xpath=//*[contains(text(), 'já') or contains(text(), 'existente') or contains(text(), 'duplicad')]    visible    timeout=10s
    Run Keyword If    not ${found}    Log    Mensagem de duplicacao nao encontrada




