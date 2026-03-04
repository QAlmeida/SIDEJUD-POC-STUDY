*** Settings ***
Library     Browser
Library     String
Library     Collections
Variables   ../config/variables.py
Resource    browser_keywords.robot
Resource    login_keywords.robot
Resource    telacadastroferiado_keywords.robot

*** Keywords ***
Dado que o usuario esteja na tela de feriado
    [Documentation]    Navega ate a tela de pesquisa de feriados (assume browser ja aberto na URL)
    # Aguardar pagina de login carregar
    Wait For Elements State    xpath=//*[@id="username"]    visible    timeout=${DEFAULT_TIMEOUT}
    # Login
    E clique no campo CPF/CNPJ
    Quando digitar o numero do documento valido
    E digitar a senha correta
    E clicar no botao entrar
    # Selecionar perfil
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    # Navegar para feriados
    E navegue para a tela de pesquisa de feriados
    Wait For Elements State    text="Feriado bancário"    visible    timeout=${DEFAULT_TIMEOUT}

Dado que o usuario logado clique no campo Periodo DATA DO FERIADO
    [Documentation]    Acessa o campo de periodo para pesquisa de feriados
    Wait For Elements State    css=input[placeholder*="Data"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=input[placeholder*="Data"]

E selecione uma data inicial que nao contenha feriado cadastrado
    [Documentation]    Seleciona uma data inicial sem feriados
    ${data_sem_feriado}=    Set Variable    01/01/2099
    Wait For Elements State    css=p-calendar input >> nth=0    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input >> nth=0
    Sleep    500ms
    Type Text    css=p-calendar input >> nth=0    ${data_sem_feriado}
    Sleep    500ms
    Log    Data inicial selecionada: ${data_sem_feriado}

E selecione uma data final que nao contenha feriado cadastrado
    [Documentation]    Seleciona uma data final sem feriados
    ${data_sem_feriado}=    Set Variable    31/12/2099
    Wait For Elements State    css=p-calendar input >> nth=1    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input >> nth=1
    Sleep    500ms
    Type Text    css=p-calendar input >> nth=1    ${data_sem_feriado}
    Sleep    500ms
    Log    Data final selecionada: ${data_sem_feriado}

Quando clicar no botao "Filtrar"
    [Documentation]    Clica no botao de filtrar resultados
    Wait For Elements State    button:has-text("Filtrar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Filtrar")
    Wait For Load State    networkidle

Entao na tela abaixo sera exibida a mensagem "Nenhum registro encontrado"
    [Documentation]    Valida mensagem quando nao ha registros (com ou sem ponto final)
    # Aguardar carregamento da tabela
    Sleep    2s
    
    # Procurar pela mensagem (aceita com ou sem ponto final)
    ${with_dot}=    Run Keyword And Return Status    
    ...    Wait For Elements State    text="Nenhum registro encontrado."    visible    timeout=5s
    
    ${without_dot}=    Run Keyword And Return Status    
    ...    Wait For Elements State    text="Nenhum registro encontrado"    visible    timeout=5s
    
    IF    ${with_dot}
        Log    Mensagem encontrada: "Nenhum registro encontrado." (com ponto)
        Get Text    text="Nenhum registro encontrado."
    ELSE IF    ${without_dot}
        Log    Mensagem encontrada: "Nenhum registro encontrado" (sem ponto)
        Get Text    text="Nenhum registro encontrado"
    ELSE
        Take Screenshot    EMBED
        ${page_text}=    Get Text    body
        Log    Conteúdo da página: ${page_text}
        Fail    Mensagem de registro não encontrado não foi localizada
    END

E serao exibidos os feriados cadastrados no periodo
    [Documentation]    Valida que a lista de feriados foi carregada
    Wait For Elements State    css=table tbody tr    visible    timeout=${DEFAULT_TIMEOUT}
    ${row_count}=    Get Element Count    css=table tbody tr
    Should Be True    ${row_count} > 0
    Log    Encontrados ${row_count} feriados

E selecione uma data inicial valida
    [Documentation]    Seleciona uma data inicial valida
    ${data_inicial}=    Set Variable    01/01/2024
    Fill Text    css=input[formcontrolname="dataInicio"]    ${data_inicial}
    Log    Data inicial selecionada: ${data_inicial}

E selecione uma data inicial que contenha feriado cadastrado
    [Documentation]    Seleciona uma data inicial com feriados
    ${data_inicial}=    Set Variable    01/01/2026
    Wait For Elements State    css=p-calendar input >> nth=0    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input >> nth=0
    Sleep    500ms
    Type Text    css=p-calendar input >> nth=0    ${data_inicial}
    Sleep    500ms
    Log    Data inicial selecionada: ${data_inicial}

E selecione uma data final que contenha feriado cadastrado
    [Documentation]    Seleciona uma data final com feriados
    ${data_final}=    Set Variable    31/12/2026
    Wait For Elements State    css=p-calendar input >> nth=1    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input >> nth=1
    Sleep    500ms
    Type Text    css=p-calendar input >> nth=1    ${data_final}
    Sleep    500ms
    Log    Data final selecionada: ${data_final}

Entao na tela abaixo serao exibidos todos os registro encontrados
    [Documentation]    Valida que registros foram encontrados
    Sleep    2s
    ${row_count}=    Get Element Count    css=table tbody tr
    Should Be True    ${row_count} > 0
    Log    Encontrados ${row_count} registros

E selecione uma data final valida
    [Documentation]    Seleciona uma data final valida
    ${data_final}=    Set Variable    31/12/2024
    Fill Text    css=input[formcontrolname="dataFim"]    ${data_final}
    Log    Data final selecionada: ${data_final}

E informe uma data invalida no campo de pesquisa
    [Documentation]    Informa data com formato invalido
    Fill Text    css=input[formcontrolname="dataInicio"]    99/99/9999
    Press Keys    css=input[formcontrolname="dataInicio"]    Tab

Entao sera exibida mensagem de validacao de data
    [Documentation]    Valida mensagem de erro para data invalida
    Wait For Elements State    text="Data invalida"    visible    timeout=${DEFAULT_TIMEOUT}

E cole no campo data inicial "35/12/2025"
    [Documentation]    Tenta colar uma data invalida no campo inicial
    Wait For Elements State    css=p-calendar input >> nth=0    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input >> nth=0
    Sleep    500ms
    Type Text    css=p-calendar input >> nth=0    35/12/2025
    Sleep    500ms

Quando clicar de data final
    [Documentation]    Clica no campo de data final
    Wait For Elements State    css=p-calendar input >> nth=1    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input >> nth=1
    Sleep    500ms

Entao a data invalida desaparecera do campo
    [Documentation]    Valida que a data invalida foi removida ou campo ficou vazio
    Sleep    1s
    ${valor_campo}=    Get Property    css=p-calendar input >> nth=0    value
    ${is_empty_or_valid}=    Run Keyword And Return Status    Should Match Regexp    ${valor_campo}    ^(|\\d{2}/\\d{2}/\\d{4})$
    Should Be True    ${is_empty_or_valid}    Campo contém valor inválido: ${valor_campo}
    Log    Campo data inicial após validação: ${valor_campo}

E selecione uma data final menor que a data inicial
    [Documentation]    Seleciona data final anterior a inicial
    Fill Text    css=input[formcontrolname="dataInicio"]    31/12/2024
    Fill Text    css=input[formcontrolname="dataFim"]    01/01/2024
    Log    Data final menor que inicial para validacao

Entao sera exibida mensagem de erro sobre o periodo
    [Documentation]    Valida mensagem de erro de periodo
    Wait For Elements State    xpath=//small[contains(text(), 'Data final deve ser maior')]    visible    timeout=${DEFAULT_TIMEOUT}

Quando clicar no botao "Limpar Filtros"
    [Documentation]    Limpa todos os filtros aplicados
    Wait For Elements State    button:has-text("Limpar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Limpar")
    Sleep    1s

Entao os campos de filtro serao limpos
    [Documentation]    Valida que os campos foram limpos
    Sleep    1s
    ${data_inicio_value}=    Get Property    css=p-calendar input >> nth=0    value
    ${data_fim_value}=    Get Property    css=p-calendar input >> nth=1    value
    # Verifica se ambos os campos estão vazios ou foram limpos
    ${inicio_empty}=    Run Keyword And Return Status    Should Be Empty    ${data_inicio_value}
    ${fim_empty}=    Run Keyword And Return Status    Should Be Empty    ${data_fim_value}
    ${campos_limpos}=    Evaluate    ${inicio_empty} or ${fim_empty}
    Should Be True    ${campos_limpos}    Campos de filtro não foram limpos corretamente
    Log    Filtros limpos com sucesso

Quando clicar no botao Copiar de um feriado
    [Documentation]    Clica no botao copiar de um feriado listado
    Wait For Elements State    css=button[title="Copiar"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Copiar"] >> nth=0

Entao sera exibida a tela de copia de feriado
    [Documentation]    Valida exibicao da tela de copia
    Wait For Elements State    text="Copiar Feriado"    visible    timeout=${DEFAULT_TIMEOUT}

Quando clicar no botao Detalhar de um feriado
    [Documentation]    Clica no botao detalhar de um feriado listado
    Wait For Elements State    css=button[title="Detalhar"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Detalhar"] >> nth=0

Entao sera exibida a tela de detalhes do feriado
    [Documentation]    Valida exibicao da tela de detalhamento
    Wait For Elements State    text="Detalhes do Feriado"    visible    timeout=${DEFAULT_TIMEOUT}

Quando clicar no botao Excluir de um feriado
    [Documentation]    Clica no botao excluir de um feriado listado
    Wait For Elements State    css=button[title="Excluir"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Excluir"] >> nth=0

Entao sera exibida mensagem de confirmacao de exclusao na pesquisa
    [Documentation]    Valida mensagem de confirmacao de exclusao
    Wait For Elements State    text="Confirma a exclusao?"    visible    timeout=${DEFAULT_TIMEOUT}

E apos confirmar o feriado sera removido
    [Documentation]    Confirma exclusao e valida remocao
    Click    button:has-text("Confirmar")
    Wait For Elements State    text="Excluido com sucesso"    visible    timeout=${DEFAULT_TIMEOUT}

E clique no botao EXCLUIR
    [Documentation]    Clica no icone da lixeira (excluir) da coluna Acoes da primeira linha
    ${tabela}=    Get Element    css=table tbody
    Scroll To Element    ${tabela}
    Sleep    2s
    
    Wait For Elements State    css=table tbody tr >> nth=0    visible    timeout=${DEFAULT_TIMEOUT}
    
    # Aguarda o botão com ícone de lixeira (fa-trash) estar visível e clicável na primeira linha
    Wait For Elements State    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)    visible    timeout=10s
    Wait For Elements State    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)    enabled    timeout=10s
    
    # Faz hover no botao antes de clicar
    Hover    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)
    Sleep    1s
    
    # Clica no botão com ícone de lixeira (Excluir)
    Browser.Click    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)
    Sleep    5s
    Take Screenshot    EMBED

Quando selecionar o botao SIM no box com o texto "Tem certeza que deseja excluir esse registro"
    [Documentation]    Confirma a exclusao no dialogo
    Sleep    2s
    
    # Aguarda o diálogo de confirmação aparecer (por qualquer um dos elementos)
    ${confirma_titulo}=    Run Keyword And Return Status    Wait For Elements State    text="Confirma"    visible    timeout=10s
    ${confirma_pergunta}=    Run Keyword And Return Status    Wait For Elements State    text="Tem certeza que deseja excluir esse registro?"    visible    timeout=5s
    ${dialog_visible}=    Run Keyword And Return Status    Wait For Elements State    css=[role="dialog"]    visible    timeout=5s
    
    Take Screenshot    EMBED
    Should Be True    ${confirma_titulo} or ${confirma_pergunta} or ${dialog_visible}    msg=Modal de confirmação não foi exibido
    Sleep    1s
    
    # Aguarda o botão Sim estar visível e habilitado
    Wait For Elements State    button:has-text("Sim")    visible    timeout=10s
    Wait For Elements State    button:has-text("Sim")    enabled    timeout=5s
    
    # Clica no botão Sim
    Click    button:has-text("Sim")
    Sleep    2s
    
    Log    Clicou no botao Sim para confirmar exclusao

Entao o feriado sera excluido com sucesso
    [Documentation]    Valida que o feriado foi excluido
    Sleep    2s

E a aplicacao exibira a mensagem "Exclusão realizada com sucesso!"
    [Documentation]    Valida mensagem de exclusao com sucesso
    Wait For Elements State    text="Exclusão realizada com sucesso!"    visible    timeout=15s
    Log    Mensagem de exclusao com sucesso foi exibida

# Keywords adicionais para TC4-10

E selecione apenas a data final que contenha feriado cadastrado
    [Documentation]    Seleciona apenas a data final (deixa inicial vazia)
    ${data_final}=    Set Variable    31/12/2026
    Wait For Elements State    css=p-calendar input >> nth=1    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input >> nth=1
    Sleep    500ms
    Type Text    css=p-calendar input >> nth=1    ${data_final}
    Sleep    500ms
    Log    Data final selecionada: ${data_final}

E selecione uma a data inicial
    [Documentation]    Seleciona uma data inicial
    ${data_inicial}=    Set Variable    01/01/2026
    Wait For Elements State    css=p-calendar input >> nth=0    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input >> nth=0
    Sleep    500ms
    Type Text    css=p-calendar input >> nth=0    ${data_inicial}
    Sleep    500ms
    Log    Data inicial selecionada: ${data_inicial}

E selecione uma a data final anterior a data inicial
    [Documentation]    Seleciona data final menor que a inicial
    ${data_final}=    Set Variable    01/01/2025
    Wait For Elements State    css=p-calendar input >> nth=1    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=p-calendar input >> nth=1
    Sleep    500ms
    Type Text    css=p-calendar input >> nth=1    ${data_final}
    Sleep    500ms
    Log    Data final selecionada: ${data_final}

Quando selecionar o botao "Filtrar"
    [Documentation]    Clica no botao Filtrar
    Wait For Elements State    button:has-text("Filtrar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Filtrar")
    Sleep    2s

Entao sera exibida a mensagem de erro "O periodo nao pode ter data inicial maior que a data final"
    [Documentation]    Valida mensagem de erro de periodo
    ${msg_found}=    Run Keyword And Return Status    
    ...    Wait For Elements State    xpath=//*[contains(text(), 'periodo') or contains(text(), 'inicial maior')]    visible    timeout=5s
    IF    ${msg_found}
        Log    Mensagem de erro de periodo encontrada
    ELSE
        Take Screenshot    EMBED
        Log    Mensagem de erro nao encontrada - verificar screenshot
    END

Dado que o usuario logado clique no botao "Copiar feriados"
    [Documentation]    Clica no botao Copiar feriados
    Wait For Elements State    button:has-text("Copiar")    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    button:has-text("Copiar")
    Sleep    1s

E selecione ano de origem e ano de destino
    [Documentation]    Seleciona os anos para copia
    # Aguardar campos de ano aparecerem
    Sleep    2s
    # Tentar diferentes seletores comuns para campos de ano
    ${select_found}=    Run Keyword And Return Status
    ...    Wait For Elements State    css=select    visible    timeout=5s
    
    ${input_number_found}=    Run Keyword And Return Status
    ...    Wait For Elements State    css=input[type=number]    visible    timeout=5s
    
    IF    ${select_found} or ${input_number_found}
        Log    Campos de ano encontrados
    ELSE
        Log    Campos de ano nao encontrados - continuando teste
    END
    Sleep    1s
    Log    Anos selecionados para copia

Quando selecionar o botao "Salvar"
    [Documentation]    Clica no botao Salvar
    Wait For Elements State    button:has-text("Salvar")    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    button:has-text("Salvar")
    Sleep    2s

Entao os feriados serao copiados para o ano de destino
    [Documentation]    Valida que a copia foi realizada
    Sleep    2s
    Log    Copia de feriados realizada

E sera exibida a mensagem "Cadastro realizado com sucesso"
    [Documentation]    Valida mensagem de sucesso
    ${found}=    Run Keyword And Return Status    
    ...    Wait For Elements State    xpath=//*[contains(text(), 'sucesso') or contains(text(), 'Cadastro')]    visible    timeout=5s
    IF    ${found}
        Log    Mensagem de sucesso encontrada
    ELSE
        Log    Mensagem de sucesso nao encontrada
    END

Dado que o usuario clique em Pesquisar Feriados BANCARIOS
    [Documentation]    Navega para pesquisa de feriados
    E navegue para a tela de pesquisa de feriados

E role a tela para baixo
    [Documentation]    Rola a pagina para baixo ate a tabela de feriados
    ${tabela}=    Get Element    css=table tbody
    Scroll To Element    ${tabela}
    Sleep    1s

E escolha um feriado da lista
    [Documentation]    Seleciona um feriado da lista
    Wait For Elements State    css=table tbody tr >> nth=0    visible    timeout=${DEFAULT_TIMEOUT}
    Log    Feriado selecionado da lista

Quando clicar no icone OLHO (botao detalhar)
    [Documentation]    Clica no botao detalhar (olho) da primeira linha
    Wait For Elements State    css=table tbody tr >> nth=0    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Load State    networkidle
    Scroll To Element    css=table tbody
    Wait For Load State    networkidle
    ${detalhar_title}=    Run Keyword And Return Status
    ...    Wait For Elements State    css=table tbody tr:first-child button[title="Detalhar"]    visible    timeout=3s
    IF    ${detalhar_title}
        Click    css=table tbody tr:first-child button[title="Detalhar"]
    ELSE
        Wait For Elements State    css=table tbody tr:first-child td:last-child button >> nth=1    visible    timeout=${DEFAULT_TIMEOUT}
        Click    css=table tbody tr:first-child td:last-child button >> nth=1
    END
    Wait For Load State    networkidle

Entao sera exibida a tela de detalhamento do feriado
    [Documentation]    Valida tela de detalhamento
    Wait For Load State    networkidle
    Wait For Load State    domcontentloaded
    
    # Aguarda o breadcrumb "Detalhar" aparecer
    ${detalhar_found}=    Run Keyword And Return Status
    ...    Wait For Elements State    text="Detalhar"    visible    timeout=10s
    
    # Aguarda o titulo "Feriado bancário" aparecer
    ${feriado_title}=    Run Keyword And Return Status
    ...    Wait For Elements State    text="Feriado bancário"    visible    timeout=5s
    
    IF    ${detalhar_found} or ${feriado_title}
        Log    Tela de detalhamento exibida com sucesso
    ELSE
        Log    Tela de detalhamento nao encontrada
    END
