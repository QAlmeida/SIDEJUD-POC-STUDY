*** Settings ***
Library     Browser
Library     String
Library     Collections
Variables   ../config/variables.py
Resource    browser_keywords.robot
Resource    login_keywords.robot
Resource    cadastrotabelair_keywords.robot

*** Keywords ***
Quando navegar para a tela de pesquisa de tabelas regressivas
    [Documentation]    Navega para tela de pesquisa de tabelas IR
    Wait For Elements State    css=button.btn-hamburger    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button.btn-hamburger
    Wait For Elements State    text="Remuneracao"    visible    timeout=${DEFAULT_TIMEOUT}
    Click    text="Remuneracao"
    Wait For Elements State    text="Pesquisar Tabelas IR"    visible    timeout=${DEFAULT_TIMEOUT}
    Click    text="Pesquisar Tabelas IR"
    Wait For Load State    networkidle

E o sistema nao houver registros cadastrados
    [Documentation]    Condicao onde nao ha registros
    Log    Sistema sem registros cadastrados

Entao sera exibida a tela de pesquisa vazia
    [Documentation]    Valida tela vazia
    Wait For Elements State    text="Tabelas Regressivas do IR"    visible    timeout=${DEFAULT_TIMEOUT}

E sera exibida mensagem "Nenhum registro localizado"
    [Documentation]    Valida mensagem de lista vazia
    Wait For Elements State    text="Nenhum registro localizado"    visible    timeout=${DEFAULT_TIMEOUT}

E existam tabelas regressivas cadastradas
    [Documentation]    Condicao onde existem registros
    Log    Assume que existem tabelas cadastradas

Quando navegar para a tela de pesquisa
    [Documentation]    Alias para navegar para pesquisa
    Quando navegar para a tela de pesquisa de tabelas regressivas

Entao sera exibida a tela com lista de tabelas
    [Documentation]    Valida exibicao da lista
    Wait For Elements State    text="Tabelas Regressivas do IR"    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Elements State    css=table    visible    timeout=${DEFAULT_TIMEOUT}

E os registros serao listados em tabela
    [Documentation]    Valida registros em tabela
    Wait For Elements State    css=table tbody tr    visible    timeout=${DEFAULT_TIMEOUT}
    ${count}=    Get Element Count    css=table tbody tr
    Should Be True    ${count} > 0
    Log    Encontradas ${count} tabelas

E esteja na tela de pesquisa de tabelas regressivas
    [Documentation]    Pre-condicao estar na tela de pesquisa
    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Espirito Santo
    Quando navegar para a tela de pesquisa de tabelas regressivas

Quando informar periodo de pesquisa
    [Documentation]    Informa periodo para filtro
    Fill Text    css=input[formcontrolname="dataInicio"]    01/01/2024
    Fill Text    css=input[formcontrolname="dataFim"]    31/12/2024

Entao o sistema filtrara as tabelas pelo periodo
    [Documentation]    Valida filtragem por periodo
    Click    button:has-text("Filtrar")
    Wait For Load State    networkidle
    Wait For Elements State    css=table tbody tr    visible    timeout=${DEFAULT_TIMEOUT}

E apenas tabelas no periodo serao exibidas
    [Documentation]    Valida resultado do filtro
    ${count}=    Get Element Count    css=table tbody tr
    Should Be True    ${count} > 0

Quando informar data de inicio da vigencia
    [Documentation]    Informa data de inicio
    Fill Text    css=input[formcontrolname="dataInicio"]    01/01/2024

Entao o sistema filtrara as tabelas pela data informada
    [Documentation]    Valida filtragem por data
    Click    button:has-text("Filtrar")
    Wait For Load State    networkidle

E apenas tabelas a partir dessa data serao exibidas
    [Documentation]    Valida resultado do filtro de inicio
    Wait For Elements State    css=table tbody tr    visible    timeout=${DEFAULT_TIMEOUT}

Quando informar data de termino da vigencia
    [Documentation]    Informa data de termino
    Fill Text    css=input[formcontrolname="dataFim"]    31/12/2024

E apenas tabelas ate essa data serao exibidas
    [Documentation]    Valida resultado do filtro de termino
    Wait For Elements State    css=table tbody tr    visible    timeout=${DEFAULT_TIMEOUT}

Quando informar data de inicio maior que data de termino
    [Documentation]    Informa datas invertidas
    Fill Text    css=input[formcontrolname="dataInicio"]    31/12/2024
    Fill Text    css=input[formcontrolname="dataFim"]    01/01/2024
    Press Keys    css=input[formcontrolname="dataFim"]    Tab

E o filtro nao sera aplicado
    [Documentation]    Valida que filtro nao e aplicado
    ${erros}=    Get Element Count    css=.ng-invalid
    Should Be True    ${erros} > 0

E esteja na tela de pesquisa com filtros aplicados
    [Documentation]    Pre-condicao com filtros aplicados
    E esteja na tela de pesquisa de tabelas regressivas
    Quando informar periodo de pesquisa
    Click    button:has-text("Filtrar")
    Wait For Load State    networkidle

Quando clicar no botao Limpar Filtros
    [Documentation]    Limpa filtros aplicados
    Wait For Elements State    button:has-text("Limpar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Limpar")

Entao todos os filtros serao removidos
    [Documentation]    Valida remocao dos filtros
    ${data_inicio}=    Get Attribute    css=input[formcontrolname="dataInicio"]    value
    Should Be Empty    ${data_inicio}

E a lista completa de tabelas sera exibida novamente
    [Documentation]    Valida exibicao da lista completa
    Wait For Elements State    css=table tbody tr    visible    timeout=${DEFAULT_TIMEOUT}

Quando clicar no botao Cadastrar Nova Tabela
    [Documentation]    Navega para cadastro de nova tabela
    Wait For Elements State    button:has-text("Cadastrar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Cadastrar")
    Wait For Load State    networkidle

Entao sera redirecionado para tela de cadastro
    [Documentation]    Valida redirecionamento
    Wait For Elements State    text="Cadastro de Tabela Regressiva do IR"    visible    timeout=${DEFAULT_TIMEOUT}

E a tela sera exibida vazia pronta para novo cadastro
    [Documentation]    Valida formulario vazio
    ${valor}=    Get Attribute    css=input[formcontrolname="dataInicio"]    value
    Should Be Empty    ${valor}

E esteja na tela de pesquisa com registros
    [Documentation]    Pre-condicao com registros na pesquisa
    E esteja na tela de pesquisa de tabelas regressivas
    # Assume que ha registros

Quando clicar no botao Detalhar de uma tabela
    [Documentation]    Detalha uma tabela
    Wait For Elements State    css=button[title="Detalhar"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Detalhar"] >> nth=0
    Wait For Load State    networkidle

Entao sera exibida a tela com detalhes da tabela
    [Documentation]    Valida tela de detalhes
    Wait For Elements State    text="Detalhes da Tabela"    visible    timeout=${DEFAULT_TIMEOUT}

E todas as faixas e valores serao visiveis
    [Documentation]    Valida exibicao de faixas
    Wait For Elements State    css=.faixa-detalhe    visible    timeout=${DEFAULT_TIMEOUT}

Quando clicar no botao Editar de uma tabela
    [Documentation]    Edita uma tabela
    Wait For Elements State    css=button[title="Editar"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Editar"] >> nth=0
    Wait For Load State    networkidle

Entao sera redirecionado para tela de edicao
    [Documentation]    Valida redirecionamento para edicao
    Wait For Elements State    text="Edicao de Tabela Regressiva do IR"    visible    timeout=${DEFAULT_TIMEOUT}

E o formulario sera populado com dados da tabela
    [Documentation]    Valida formulario preenchido
    ${valor}=    Get Attribute    css=input[formcontrolname="dataInicio"]    value
    Should Not Be Empty    ${valor}

Quando clicar no botao Excluir de uma tabela
    [Documentation]    Exclui uma tabela
    Wait For Elements State    css=button[title="Excluir"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Excluir"] >> nth=0

E apos confirmar a tabela sera removida do sistema
    [Documentation]    Confirma e valida exclusao
    Wait For Elements State    button:has-text("Confirmar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Confirmar")
    Wait For Elements State    text="Excluido com sucesso"    visible    timeout=${DEFAULT_TIMEOUT}
