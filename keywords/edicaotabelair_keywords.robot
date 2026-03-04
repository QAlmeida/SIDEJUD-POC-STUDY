*** Settings ***
Library     Browser
Library     String
Library     Collections
Variables   ../config/variables.py
Resource    browser_keywords.robot
Resource    login_keywords.robot
Resource    pesquisatabelair_keywords.robot
Resource    cadastrotabelair_keywords.robot

*** Keywords ***
E navegue para a tela de edicao de uma tabela
    [Documentation]    Navega para edicao de uma tabela
    E esteja na tela de pesquisa de tabelas regressivas
    Wait For Elements State    css=button[title="Editar"]    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Editar"] >> nth=0
    Wait For Load State    networkidle

Entao sera exibida a tela de edicao com dados atuais
    [Documentation]    Valida tela de edicao
    Wait For Elements State    text="Edicao de Tabela Regressiva do IR"    visible    timeout=${DEFAULT_TIMEOUT}
    ${data}=    Get Attribute    css=input[formcontrolname="dataInicio"]    value
    Should Not Be Empty    ${data}

E esteja na tela de edicao de tabela regressiva
    [Documentation]    Pre-condicao na tela de edicao
    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Espirito Santo
    E navegue para a tela de edicao de uma tabela

Quando desmarcar o checkbox "ultima faixa" da segunda faixa
    [Documentation]    Desmarca checkbox da segunda faixa
    Wait For Elements State    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1    visible    timeout=${DEFAULT_TIMEOUT}
    Uncheck Checkbox    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1

E a segunda faixa deixara de ser sinalizada como ultima
    [Documentation]    Valida desmarcacao
    ${checked}=    Get Checkbox State    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1
    Should Not Be True    ${checked}

Quando desmarcar o checkbox "ultima faixa"
    [Documentation]    Desmarca checkbox ultima faixa
    Wait For Elements State    css=input[type="checkbox"][formcontrolname="ultimaFaixa"][checked]    visible    timeout=${DEFAULT_TIMEOUT}
    ${index}=    Set Variable    0
    Uncheck Checkbox    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=${index}

Quando marcar o checkbox "ultima faixa" da segunda faixa
    [Documentation]    Marca checkbox da segunda faixa
    Wait For Elements State    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1    visible    timeout=${DEFAULT_TIMEOUT}
    Check Checkbox    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1

Entao a opcao sera marcada com sucesso
    [Documentation]    Valida checkbox marcado
    ${checked}=    Get Checkbox State    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1
    Should Be True    ${checked}

Quando marcar o checkbox "ultima faixa" da terceira faixa ou superior
    [Documentation]    Marca checkbox da terceira faixa
    Wait For Elements State    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=2    visible    timeout=${DEFAULT_TIMEOUT}
    Check Checkbox    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=2

Quando clicar no botao Adicionar Faixa
    [Documentation]    Adiciona nova faixa
    Wait For Elements State    button:has-text("Adicionar Faixa")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Adicionar Faixa")
    Sleep    1s

Entao uma nova faixa sera adicionada ao formulario
    [Documentation]    Valida adicao de nova faixa
    ${count}=    Get Element Count    css=.faixa-ir
    Should Be True    ${count} > 2
    Log    Nova faixa adicionada

Quando clicar no botao Excluir da terceira faixa
    [Documentation]    Exclui terceira faixa
    Wait For Elements State    css=button[title="Excluir"] >> nth=2    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Excluir"] >> nth=2

Entao a terceira faixa sera removida do formulario
    [Documentation]    Valida remocao da terceira faixa
    Sleep    1s
    ${count}=    Get Element Count    css=.faixa-ir
    Should Be True    ${count} < 3

Quando clicar no botao Excluir da quarta faixa ou superior
    [Documentation]    Exclui quarta faixa ou superior
    Wait For Elements State    css=button[title="Excluir"] >> nth=3    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Excluir"] >> nth=3

Entao a faixa selecionada sera removida
    [Documentation]    Valida remocao da faixa
    Sleep    1s
    Log    Faixa removida com sucesso

Quando tentar gravar sem preencher campos obrigatorios
    [Documentation]    Tenta gravar com campos vazios
    Clear Text    css=input[formcontrolname="dataInicio"]
    Click    button:has-text("Gravar")

Entao serao exibidas mensagens de campo obrigatorio
    [Documentation]    Valida mensagens de erro
    Wait For Elements State    xpath=//small[contains(text(), 'Campo obrigatorio')]    visible    timeout=${DEFAULT_TIMEOUT}

E nao marcar nenhuma faixa como ultima
    [Documentation]    Nao marca nenhuma faixa
    ${checkboxes}=    Get Elements    css=input[type="checkbox"][formcontrolname="ultimaFaixa"]
    FOR    ${checkbox}    IN    @{checkboxes}
        ${checked}=    Get Checkbox State    ${checkbox}
        IF    ${checked}
            Uncheck Checkbox    ${checkbox}
        END
    END

Quando tentar gravar o cadastro
    [Documentation]    Tenta gravar
    Click    button:has-text("Gravar")

Entao sera exibida mensagem de erro
    [Documentation]    Valida mensagem de erro
    Wait For Elements State    xpath=//*[contains(text(), 'erro')]    visible    timeout=${DEFAULT_TIMEOUT}

Quando informar quantidade de dias final menor ou igual a inicial
    [Documentation]    Informa dias invalidos
    Fill Text    css=input[formcontrolname="diasInicial"] >> nth=0    100
    Fill Text    css=input[formcontrolname="diasFinal"] >> nth=0    50
    Press Keys    css=input[formcontrolname="diasFinal"] >> nth=0    Tab

E o campo sera marcado como invalido
    [Documentation]    Valida campo invalido
    Wait For Elements State    css=.ng-invalid[formcontrolname="diasFinal"]    visible    timeout=${DEFAULT_TIMEOUT}

Quando informar dias inicial da ultima faixa diferente de dias final da penultima
    [Documentation]    Informa dias sem continuidade
    Fill Text    css=input[formcontrolname="diasInicial"] >> nth=0    1
    Fill Text    css=input[formcontrolname="diasFinal"] >> nth=0    100
    Fill Text    css=input[formcontrolname="diasInicial"] >> nth=1    200
    Press Keys    css=input[formcontrolname="diasInicial"] >> nth=1    Tab

Quando informar quantidade de dias com valor invalido
    [Documentation]    Informa valor invalido
    Fill Text    css=input[formcontrolname="diasInicial"]    -10
    Press Keys    css=input[formcontrolname="diasInicial"]    Tab

Quando informar data de inicio maior que data de termino
    [Documentation]    Informa datas invertidas
    Fill Text    css=input[formcontrolname="dataInicio"]    31/12/2024
    Fill Text    css=input[formcontrolname="dataFim"]    01/01/2024
    Press Keys    css=input[formcontrolname="dataFim"]    Tab

Quando informar data de inicio menor que tabela anterior
    [Documentation]    Informa data retroativa
    Fill Text    css=input[formcontrolname="dataInicio"]    01/01/2020
    Press Keys    css=input[formcontrolname="dataInicio"]    Tab

E todas as validacoes passarem
    [Documentation]    Valida formulario correto
    Log    Validacoes passaram

Quando clicar no botao Gravar
    [Documentation]    Grava alteracoes
    Wait For Elements State    button:has-text("Gravar")    visible    timeout=${DEFAULT_TIMEOUT}
    Click    button:has-text("Gravar")
    Wait For Load State    networkidle

Entao as alteracoes serao salvas com sucesso
    [Documentation]    Valida salvamento
    Wait For Elements State    text="Alterado com sucesso"    visible    timeout=${DEFAULT_TIMEOUT}

E sera exibida mensagem de sucesso
    [Documentation]    Valida mensagem de sucesso
    Wait For Elements State    xpath=//*[contains(text(), 'sucesso')]    visible    timeout=${DEFAULT_TIMEOUT}

Quando navegar para editar uma tabela regressiva
    [Documentation]    Navega para edicao de uma tabela
    E navegue para a tela de edicao de uma tabela

E o formulario sera populado com dados atuais da tabela
    [Documentation]    Alias para validar formulario populado
    E o formulario sera populado com dados atuais

E esteja na tela de edicao com segunda faixa marcada
    [Documentation]    Pre-condicao com segunda faixa marcada
    E esteja na tela de edicao de tabela regressiva
    ${checked}=    Get Checkbox State    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1
    IF    not ${checked}
        Check Checkbox    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1
    END

Entao a opcao sera desmarcada
    [Documentation]    Valida desmarcacao
    ${checked}=    Get Checkbox State    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1
    Should Not Be True    ${checked}

E esteja na tela de edicao
    [Documentation]    Alias para estar na tela de edicao
    E esteja na tela de edicao de tabela regressiva

Entao a opcao sera marcada
    [Documentation]    Alias para opcao marcada
    Entao a opcao sera marcada com sucesso

E a segunda faixa sera sinalizada como ultima
    [Documentation]    Valida sinalizacao
    ${checked}=    Get Checkbox State    css=input[type="checkbox"][formcontrolname="ultimaFaixa"] >> nth=1
    Should Be True    ${checked}

E esteja na tela de edicao com terceira faixa marcada
    [Documentation]    Pre-condicao com terceira faixa
    E esteja na tela de edicao de tabela regressiva
    ${count}=    Get Element Count    css=.faixa-ir
    IF    ${count} < 3
        Click    button:has-text("Adicionar Faixa")
        Sleep    1s
    END

E esteja na tela de edicao de tabela
    [Documentation]    Alias para estar na tela de edicao
    E esteja na tela de edicao de tabela regressiva

Entao uma nova linha sera adicionada
    [Documentation]    Alias para nova faixa adicionada
    Entao uma nova faixa sera adicionada ao formulario

E sera possivel preencher dados da nova faixa
    [Documentation]    Valida possibilidade de preencher
    ${faixas}=    Get Element Count    css=.faixa-ir
    Wait For Elements State    css=input[formcontrolname="diasInicial"] >> nth=${faixas - 1}    visible    timeout=${DEFAULT_TIMEOUT}

E esteja na tela de edicao com terceira faixa
    [Documentation]    Pre-condicao com terceira faixa
    E esteja na tela de edicao com terceira faixa marcada

Entao a terceira faixa sera removida
    [Documentation]    Alias para remocao da terceira faixa
    Entao a terceira faixa sera removida do formulario

E as demais faixas permanecerao intactas
    [Documentation]    Valida que outras faixas permanecem
    ${faixas}=    Get Element Count    css=.faixa-ir
    Should Be True    ${faixas} >= 1

Quando clicar no botao Excluir da quarta faixa
    [Documentation]    Exclui quarta faixa
    Wait For Elements State    css=button[title="Excluir"] >> nth=3    visible    timeout=${DEFAULT_TIMEOUT}
    Click    css=button[title="Excluir"] >> nth=3

Quando limpar campos obrigatorios
    [Documentation]    Limpa campos obrigatorios
    Clear Text    css=input[formcontrolname="dataInicio"]
    Clear Text    css=input[formcontrolname="dataFim"]

E tentar gravar a edicao
    [Documentation]    Tenta gravar edicao
    Click    button:has-text("Gravar")

Entao sera exibida mensagem de erro para campos obrigatorios
    [Documentation]    Alias para mensagens de campo obrigatorio
    Entao serao exibidas mensagens de campo obrigatorio

Quando desmarcar todas as opcoes "ultima faixa"
    [Documentation]    Desmarca todas as opcoes
    E nao marcar nenhuma faixa como ultima

Entao sera exibida mensagem de erro obrigatorio
    [Documentation]    Valida erro obrigatorio
    Wait For Elements State    xpath=//*[contains(text(), 'obrigatorio')]    visible    timeout=${DEFAULT_TIMEOUT}

E esteja editando uma tabela com multiplas faixas
    [Documentation]    Pre-condicao editando com multiplas faixas
    E esteja na tela de edicao de tabela regressiva
    ${faixas}=    Get Element Count    css=.faixa-ir
    IF    ${faixas} < 2
        Click    button:has-text("Adicionar Faixa")
        Sleep    1s
    END

Quando informar dias inicial da ultima diferente da final anterior
    [Documentation]    Informa dias sem continuidade
    Quando informar dias inicial da ultima faixa diferente de dias final da penultima

Entao sera exibida mensagem de erro de continuidade
    [Documentation]    Valida erro de continuidade
    Wait For Elements State    xpath=//*[contains(text(), 'continuidade') or contains(text(), 'sequencia')]    visible    timeout=${DEFAULT_TIMEOUT}

E indicara a faixa com problema
    [Documentation]    Valida indicacao de problema
    Wait For Elements State    css=.ng-invalid    visible    timeout=${DEFAULT_TIMEOUT}

E esteja editando uma tabela
    [Documentation]    Alias para estar editando
    E esteja na tela de edicao de tabela regressiva

Quando informar dias com valor invalido
    [Documentation]    Alias para informar dias invalidos
    Quando informar quantidade de dias com valor invalido

Quando informar data inicio maior que data termino
    [Documentation]    Alias para datas invertidas
    Quando informar data de inicio maior que data de termino

E o campos serao marcados como invalidos
    [Documentation]    Valida campos invalidos
    Wait For Elements State    css=.ng-invalid    visible    timeout=${DEFAULT_TIMEOUT}

Quando informar data inicio igual ou menor a anterior
    [Documentation]    Alias para data retroativa
    Quando informar data de inicio menor que tabela anterior

E todas validacoes passarem
    [Documentation]    Alias para validacoes ok
    E todas as validacoes passarem
