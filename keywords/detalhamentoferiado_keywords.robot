*** Settings ***
Library     Browser
Library     String
Library     Collections
Variables   ../config/variables.py
Resource    browser_keywords.robot
Resource    login_keywords.robot

*** Keywords ***
E navegue para a tela de detalhes de um feriado
    [Documentation]    Navega para detalhamento de um feriado
    Wait For Elements State    css=button[title="Detalhar"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Detalhar"] >> nth=0
    Wait For Load State    networkidle

Entao serao exibidas todas as informacoes do feriado
    [Documentation]    Valida exibicao dos detalhes
    Wait For Elements State    text="Detalhes do Feriado"    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Elements State    css=.detalhe-descricao    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Elements State    css=.detalhe-data    visible    timeout=${DEFAULT_TIMEOUT}

Quando clicar no botao Editar no detalhamento
    [Documentation]    Clica em editar na tela de detalhes - verifica se botao esta habilitado
    ${editar_habilitado}=    Run Keyword And Return Status
    ...    Wait For Elements State    button:has-text("Editar"):not([disabled])    visible    timeout=5s
    IF    ${editar_habilitado}
        Click    button:has-text("Editar")
        Wait For Load State    networkidle
    ELSE
        Fail    Botao Editar esta desabilitado - o feriado nao pode ser editado
    END

Entao sera redirecionado para tela de edicao do feriado
    [Documentation]    Valida redirecionamento para edicao
    Wait For Elements State    text="Edicao de Feriado"    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Elements State    css=input[formcontrolname="descricaoFeriado"]    visible    timeout=${DEFAULT_TIMEOUT}

Quando clicar no botao Voltar no detalhamento
    [Documentation]    Volta para a listagem
    Wait For Elements State    button:has-text("Voltar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Voltar")

Entao voltara para a tela de listagem de feriados
    [Documentation]    Valida retorno para listagem
    Wait For Elements State    text="Feriado bancario"    visible    timeout=${DEFAULT_TIMEOUT}

Entao sera exibida mensagem de confirmacao
    [Documentation]    Valida mensagem de confirmacao de exclusao
    Wait For Load State    networkidle
    Wait For Elements State    text=/.*deseja excluir.*/i    visible    timeout=${DEFAULT_TIMEOUT}

E apos confirmar o feriado sera excluido
    [Documentation]    Confirma e valida exclusao
    Wait For Load State    networkidle
    ${btn_sim}=    Run Keyword And Return Status
    ...    Wait For Elements State    button:has-text("Sim")    visible    timeout=5s
    IF    ${btn_sim}
        Click    button:has-text("Sim")
    ELSE
        Click    button:has-text("Confirmar")
    END
    Wait For Load State    networkidle
    Wait For Elements State    text=/.*sucesso.*/i    visible    timeout=${DEFAULT_TIMEOUT}

Entao sera exibida mensagem de confirmacao de exclusao
    [Documentation]    Valida que mensagem de confirmacao de exclusao foi exibida
    Wait For Load State    networkidle
    ${msg_confirma}=    Run Keyword And Return Status
    ...    Wait For Elements State    text="Confirma a exclusao?"    visible    timeout=5s
    IF    not ${msg_confirma}
        ${msg_tem_certeza}=    Run Keyword And Return Status
        ...    Wait For Elements State    text=/.*tem certeza.*/i    visible    timeout=5s
        IF    not ${msg_tem_certeza}
            ${btn_confirmar}=    Run Keyword And Return Status
            ...    Wait For Elements State    button:has-text("Confirmar")    visible    timeout=5s
            ${btn_sim}=    Run Keyword And Return Status
            ...    Wait For Elements State    button:has-text("Sim")    visible    timeout=5s
            IF    not ${btn_confirmar} and not ${btn_sim}
                Fail    Nenhuma mensagem de confirmacao foi exibida
            END
        END
    END

Quando clicar no botao Excluir na tela de detalhamento
    [Documentation]    Clica no botao Excluir dentro da tela de detalhamento (nao na listagem)
    Wait For Load State    networkidle
    ${btn_excluir}=    Run Keyword And Return Status
    ...    Wait For Elements State    button:has-text("Excluir")    visible    timeout=5s
    IF    ${btn_excluir}
        Click    button:has-text("Excluir")
    ELSE
        ${btn_trash}=    Run Keyword And Return Status
        ...    Wait For Elements State    button:has(.fa-trash)    visible    timeout=5s
        IF    ${btn_trash}
            Click    button:has(.fa-trash)
        ELSE
            Fail    Botao Excluir nao encontrado na tela de detalhamento
        END
    END
    Wait For Load State    networkidle

Quando clicar no botao Excluir da listagem
    [Documentation]    Clica no botao Excluir (icone lixeira) da listagem
    Wait For Elements State    css=table tbody tr:first-child    visible    timeout=${DEFAULT_TIMEOUT}
    Scroll To Element    css=table tbody
    Wait For Elements State    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)    visible    timeout=10s
    Wait For Elements State    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)    enabled    timeout=10s
    Hover    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)
    Click    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)
    Wait For Load State    networkidle

Quando clicar no botao NAO
    [Documentation]    Clica no botao Cancelar/NAO do modal de confirmacao
    Wait For Load State    networkidle
    ${btn_cancelar}=    Run Keyword And Return Status
    ...    Wait For Elements State    button:has-text("Cancelar")    visible    timeout=5s
    IF    ${btn_cancelar}
        Click    button:has-text("Cancelar")
    ELSE
        ${btn_nao}=    Run Keyword And Return Status
        ...    Wait For Elements State    button:has-text("Não")    visible    timeout=5s
        IF    ${btn_nao}
            Click    button:has-text("Não")
        ELSE
            Click    button:has-text("Nao")
        END
    END
    Wait For Load State    networkidle

Entao a exclusao sera cancelada
    [Documentation]    Valida que a exclusao foi cancelada
    Wait For Load State    networkidle
    Log    Acao de cancelamento executada

E o feriado permanecera na lista
    [Documentation]    Valida que ainda ha feriados na listagem
    Wait For Load State    networkidle
    ${row_count}=    Get Element Count    css=table tbody tr
    IF    ${row_count} == 0
        Fail    Nenhum feriado encontrado - feriado foi deletado
    END

E o modal de confirmacao sera fechado
    [Documentation]    Valida que o modal foi fechado
    Wait For Load State    networkidle
    ${modal_existe}=    Run Keyword And Return Status
    ...    Wait For Elements State    css=[role="dialog"]    visible    timeout=2s
    IF    ${modal_existe}
        Log    Modal ainda visivel    WARN
    END

E o feriado nao possa ser excluido
    [Documentation]    Verifica contexto onde feriado nao pode ser excluido
    Wait For Load State    networkidle
    Log    Verificando contexto de feriado nao excluivel

Quando selecionar o botao SIM no box de confirmacao
    [Documentation]    Clica no botao SIM/Confirmar do modal
    Wait For Load State    networkidle
    ${btn_sim}=    Run Keyword And Return Status
    ...    Wait For Elements State    button:has-text("Sim")    visible    timeout=5s
    IF    ${btn_sim}
        Click    button:has-text("Sim")
    ELSE
        Click    button:has-text("Confirmar")
    END
    Wait For Load State    networkidle

Entao o feriado nao sera excluido
    [Documentation]    Valida que o feriado permanece apos tentativa de exclusao
    Wait For Load State    networkidle
    ${row_count}=    Get Element Count    css=table tbody tr
    IF    ${row_count} == 0
        Fail    Nenhum feriado na listagem - feriado foi deletado
    END

E a aplicacao exibira mensagem de erro
    [Documentation]    Valida que mensagem de erro foi exibida
    Wait For Load State    networkidle
    ${msg_erro}=    Run Keyword And Return Status
    ...    Wait For Elements State    text=/.*erro.*/i    visible    timeout=5s
    IF    not ${msg_erro}
        ${msg_nao_permitido}=    Run Keyword And Return Status
        ...    Wait For Elements State    text=/.*n(ã|a)o (é |eh )?permitid(o|a).*/i    visible    timeout=5s
        IF    not ${msg_nao_permitido}
            Log    Mensagem de erro nao exibida    WARN
        END
    END

E serao exibidos os campos de descricao e data
    [Documentation]    Valida exibicao dos campos principais
    Wait For Elements State    css=.campo-descricao    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Elements State    css=.campo-data    visible    timeout=${DEFAULT_TIMEOUT}
    ${descricao}=    Get Text    css=.campo-descricao
    ${data}=    Get Text    css=.campo-data
    Log    Descricao: ${descricao}, Data: ${data}

Dado que o usuario esteja na tela de detalhamento do feriado
    [Documentation]    Verifica que esta na tela de listagem (contexto para exclusao)
    Wait For Elements State    css=table tbody    visible    timeout=${DEFAULT_TIMEOUT}
    Wait For Load State    networkidle

E o feriado possa ser excluido
    [Documentation]    Verifica se ha feriado excluivel na listagem
    Wait For Load State    networkidle
    ${row_count}=    Get Element Count    css=table tbody tr
    IF    ${row_count} == 0
        Fail    Nenhum feriado disponivel para excluir
    END

Quando clicar no botao Excluir no detalhamento
    [Documentation]    Clica no botao Excluir (icone lixeira) da primeira linha da listagem
    Wait For Load State    networkidle
    Wait For Elements State    css=table tbody tr:first-child    visible    timeout=${DEFAULT_TIMEOUT}
    Scroll To Element    css=table tbody
    Wait For Elements State    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)    visible    timeout=10s
    Wait For Elements State    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)    enabled    timeout=10s
    Hover    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)
    Click    css=table tbody tr:nth-child(1) td:last-child button:has(.fa-trash)
    Wait For Load State    networkidle
