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

Quando navegar para detalhar uma tabela
    [Documentation]    Navega para detalhamento de uma tabela
    Wait For Elements State    css=button[title="Detalhar"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Detalhar"] >> nth=0
    Wait For Load State    networkidle

Entao sera exibida a tela com detalhes completos
    [Documentation]    Valida exibicao de detalhes completos
    Wait For Elements State    text="Detalhes da Tabela Regressiva do IR"    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Elements State    css=.campo-data-inicio    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Elements State    css=.campo-data-fim    visible    timeout=${DEFAULT_TIMEOUT}

E todas as faixas serao listadas com seus valores
    [Documentation]    Valida listagem de todas as faixas
    Wait For Elements State    css=.faixa-detalhe    visible    timeout=${DEFAULT_TIMEOUT}
    ${count}=    Get Element Count    css=.faixa-detalhe
    Should Be True    ${count} > 0
    Log    Encontradas ${count} faixas

E esteja na tela de detalhamento de uma tabela
    [Documentation]    Pre-condicao na tela de detalhamento
    E esteja na tela de pesquisa de tabelas regressivas
    Quando navegar para detalhar uma tabela

Quando clicar no botao Editar
    [Documentation]    Clica no botao editar
    Wait For Elements State    button:has-text("Editar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Editar")
    Wait For Load State    networkidle

Entao sera redirecionado para tela de edicao
    [Documentation]    Valida redirecionamento para edicao
    Wait For Elements State    text="Edicao de Tabela Regressiva do IR"    visible    timeout=${DEFAULT_TIMEOUT}

E o formulario sera populado com dados atuais
    [Documentation]    Valida formulario preenchido com dados atuais
    ${data_inicio}=    Get Attribute    css=input[formcontrolname="dataInicio"]    value
    Should Not Be Empty    ${data_inicio}
    ${data_fim}=    Get Attribute    css=input[formcontrolname="dataFim"]    value
    Should Not Be Empty    ${data_fim}
    Log    Formulario populado com dados da tabela

Quando clicar no botao Excluir
    [Documentation]    Clica no botao excluir
    Wait For Elements State    button:has-text("Excluir")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Excluir")

Entao sera exibida mensagem de confirmacao
    [Documentation]    Valida mensagem de confirmacao de exclusao
    Wait For Elements State    text="Confirma a exclusao?"    visible    timeout=${DEFAULT_TIMEOUT}

E apos confirmar a tabela sera removida do sistema
    [Documentation]    Confirma e valida remocao
    Wait For Elements State    button:has-text("Confirmar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Confirmar")
    Wait For Load State    networkidle
    Wait For Elements State    text="Excluido com sucesso"    visible    timeout=${DEFAULT_TIMEOUT}
