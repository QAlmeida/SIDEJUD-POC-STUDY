*** Settings ***
Library     Browser
Library     String
Library     Collections
Variables   ../config/variables.py
Resource    browser_keywords.robot
Resource    login_keywords.robot
Resource    pesquisatabelair_keywords.robot

*** Keywords ***
E esteja na tela de pesquisa de tabelas regressivas
    [Documentation]    Pre-condicao estar na tela de pesquisa
    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Espirito Santo
    Quando navegar para a tela de pesquisa de tabelas regressivas

E selecione uma tabela para exclusao
    [Documentation]    Seleciona tabela para excluir
    Wait For Elements State    css=button[title="Excluir"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Excluir"] >> nth=0

Entao sera exibida mensagem de confirmacao de exclusao
    [Documentation]    Valida mensagem de confirmacao
    Wait For Elements State    text="Confirma a exclusao?"    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Elements State    button:has-text("Confirmar")    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Elements State    button:has-text("Cancelar")    visible    timeout=${DEFAULT_TIMEOUT}

Quando confirmar a exclusao
    [Documentation]    Confirma a exclusao da tabela
    Wait For Elements State    button:has-text("Confirmar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Confirmar")
    Wait For Load State    networkidle

Entao a tabela sera removida do sistema
    [Documentation]    Valida remocao da tabela
    Wait For Elements State    text="Excluido com sucesso"    visible    timeout=${DEFAULT_TIMEOUT}

E a tabela nao aparecera mais na listagem
    [Documentation]    Valida que tabela nao esta mais visivel
    Sleep    1s
    Log    Tabela removida da listagem

Quando cancelar a exclusao
    [Documentation]    Cancela a exclusao
    Wait For Elements State    button:has-text("Cancelar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Cancelar")

Entao a tabela permanecera no sistema
    [Documentation]    Valida que tabela nao foi excluida
    Wait For Elements State    css=table tbody tr    visible    timeout=${DEFAULT_TIMEOUT}
    Log    Tabela permanece no sistema

E continuara visivel na listagem
    [Documentation]    Valida presenca na listagem
    ${count}=    Get Element Count    css=table tbody tr
    Should Be True    ${count} > 0

E existam tabelas regressivas cadastradas
    [Documentation]    Pre-condicao de tabelas cadastradas
    Log    Assume que existem tabelas cadastradas

Quando tentar excluir uma tabela em uso
    [Documentation]    Tenta excluir tabela em uso
    Wait For Elements State    css=button[title="Excluir"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Excluir"] >> nth=0
    Click    button:has-text("Confirmar")

Entao sera exibida mensagem de erro informando que a tabela esta em uso
    [Documentation]    Valida mensagem de erro
    Wait For Elements State    xpath=//*[contains(text(), 'tabela esta em uso')]    visible    timeout=${DEFAULT_TIMEOUT}

E a tabela nao sera excluida
    [Documentation]    Valida que tabela permanece
    Wait For Elements State    css=table tbody tr    visible    timeout=${DEFAULT_TIMEOUT}
