*** Settings ***
Variables   ../../config/variables.py
Resource    ../../keywords/login_keywords.robot
Resource    ../../keywords/browser_keywords.robot
Resource    ../../keywords/validation_keywords.robot
Resource    ../../keywords/pesquisaferiado_keywords.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
Excluir feriado
    [Documentation]    excluir um feriado e validar remocao
    [Tags]    pesquisa    exclusao    funcional

    Dado que o usuario esteja na tela de feriado
    E role a tela para baixo
    E escolha um feriado da lista
    E clique no botao EXCLUIR
    Quando selecionar o botao SIM no box com o texto "Tem certeza que deseja excluir esse registro"
    Entao o feriado sera excluido com sucesso
    E a aplicacao exibira a mensagem "Exclusão realizada com sucesso!"


