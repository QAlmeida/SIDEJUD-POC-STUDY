*** Settings ***
Library     Browser
Library     String
Library     FakerLibrary    locale=pt_BR
Library     Collections
Library     OperatingSystem
Library     DateTime
Variables   ../config/variables.py
Resource    browser_keywords.robot
Resource    login_keywords.robot

*** Variables ***
${validacaoNomeFeriadoBancario}  Feriado bancario


*** Keywords ***    

E crie um feriado de teste para edicao
    [Documentation]    Cria um feriado futuro que pode ser editado/excluído - retorna para tela de listagem
    # Navegar para cadastro
    E clicar no botao NOVO
    Wait For Elements State    css=input[formcontrolname='descricaoFeriado']    visible    timeout=${DEFAULT_TIMEOUT}
    Sleep    2s
    
    # Gerar dados do feriado com data futura
    ${hoje}=    Get Current Date
    ${data_futura}=    Add Time To Date    ${hoje}    30 days
    ${dia}=    Convert Date    ${data_futura}    result_format=%d
    ${mes}=    Convert Date    ${data_futura}    result_format=%m
    ${ano}=    Convert Date    ${data_futura}    result_format=%Y
    ${data_formatada}=    Catenate    SEPARATOR=/    ${dia}    ${mes}    ${ano}
    ${nome_aleatorio}=    FakerLibrary.Words    nb=3
    ${descricao_final}=    Catenate    SEPARATOR=${SPACE}    Teste Edicao    @{nome_aleatorio}
    
    # Preencher formulário
    Type Text    css=input[formcontrolname='descricaoFeriado']    ${descricao_final}
    Sleep    1s
    
    # Tentar encontrar campo de data (pode ter diferentes seletores)
    ${has_dataFeriado}=    Run Keyword And Return Status
    ...    Wait For Elements State    css=input[formcontrolname='dataFeriado']    visible    timeout=3s
    
    ${has_p_calendar}=    Run Keyword And Return Status
    ...    Wait For Elements State    css=p-calendar input    visible    timeout=3s
    
    ${has_input_date}=    Run Keyword And Return Status
    ...    Wait For Elements State    css=input[type='date']    visible    timeout=3s
    
    IF    ${has_dataFeriado}
        Type Text    css=input[formcontrolname='dataFeriado']    ${data_formatada}
        Press Keys    css=input[formcontrolname='dataFeriado']    Tab
    ELSE IF    ${has_p_calendar}
        Type Text    css=p-calendar input    ${data_formatada}
        Press Keys    css=p-calendar input    Tab
    ELSE IF    ${has_input_date}
        Type Text    css=input[type='date']    ${data_formatada}
        Press Keys    css=input[type='date']    Tab
    ELSE
        Fail    Campo de data não encontrado no formulário de cadastro
    END
    
    Sleep    1s
    
    # Salvar
    Click    button:has-text("Salvar")
    Sleep    5s
    
    # Aguardar toast/mensagem desaparecer
    ${has_toast}=    Run Keyword And Return Status    Wait For Elements State    css=.p-toast    visible    timeout=2s
    IF    ${has_toast}
        Sleep    3s
    END
    
    # Garantir retorno para listagem usando keyword padrão
    Sleep    2s
    E navegue para a tela de pesquisa de feriados
    Sleep    3s
    
    Log    Feriado de teste criado para edicao

Dado que o usuario clique no menu HAMBURGUER
    [Documentation]  Pre-requisito: Usuario ja autenticado - Login

    Dado que o usuario abra o link
    E clique no campo CPF/CNPJ
    Quando digitar o numero do documento valido
    E digitar a senha correta
    E clicar no botao entrar
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR

    Wait For Elements State    css=button.btn-hamburger    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=button.btn-hamburger
    Sleep    1s
    Wait For Load State    networkidle
    
E clique na opcao REMUNERACAO
    [Documentation]  Abre seletor Remuneracao
    Wait For Elements State    text="Remuneracao"    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    text="Remuneracao"
    Wait For Load State    networkidle

Quando clicar em PESQUISAR FERIADOS BANCARIOS
    [Documentation]  Clica em Pesquisar Feriados Bancarios no menu
    Wait For Elements State    text="Pesquisar Feriados Bancarios"    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    text="Pesquisar Feriados Bancarios"
    Wait For Load State    networkidle

Entao sera exibida a tela com o texto "Feriado bancario"
    [Documentation]  Validacao da tela
    Wait For Elements State    text="Feriado bancario"    visible    timeout=${DEFAULT_TIMEOUT}

E navegue para a tela de pesquisa de feriados
    [Documentation]    Navega pelo menu ate a tela de pesquisa de feriados
    Sleep    2s
    Wait For Elements State    css=button.btn-hamburger    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=button.btn-hamburger
    Sleep    5s
    Wait For Load State    domcontentloaded
    Wait For Elements State    xpath=(//span[contains(text(), 'Remuneração')])[1]    attached    timeout=${DEFAULT_TIMEOUT}
    Hover    xpath=(//span[contains(text(), 'Remuneração')])[1]
    Sleep    1s
    Browser.Click    xpath=(//span[contains(text(), 'Remuneração')])[1]
    Sleep    3s
    Wait For Elements State    xpath=(//span[contains(text(), 'feriados bancários')])[1]    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    xpath=(//span[contains(text(), 'feriados bancários')])[1]
    Sleep    3s
    Wait For Load State    networkidle

E clicar no botao NOVO
    [Documentation]    Clica no botao Novo da tela de feriados
    Wait For Elements State    css=button:has-text("Novo")    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=button:has-text("Novo")


# Cadastrar feriado nao informando campos obrigatorios - Data

Dado que o usuario logado clique no botao NOVO
    [Documentation]    Navega ate a tela de feriados e clica no botao Novo
    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegue para a tela de pesquisa de feriados
    Wait For Elements State    css=button:has-text("Novo")    visible    timeout=${DEFAULT_TIMEOUT}
    Browser.Click    css=button:has-text("Novo")
    Wait For Elements State    css=input[formcontrolname='descricaoFeriado']    visible    timeout=${DEFAULT_TIMEOUT}        
 
E clique no campo DESCRICAO DO FERIADO
    Wait For Elements State    css=input[formcontrolname='descricaoFeriado']    visible    timeout=10s
    Browser.Click    css=input[formcontrolname='descricaoFeriado']    

Quando escrever um nome para o feriado
    ${nome_aleatorio}=    FakerLibrary.Words    nb=2
    Type Text    css=input[formcontrolname='descricaoFeriado']      ${nome_aleatorio}
    Log To Console    Nome de Feriado Gerado: ${nome_aleatorio}   
   

E clicar no botao SALVAR do cadastro
    Wait For Elements State    button:has-text("Salvar")    visible    timeout=10s
    Browser.Click    button:has-text("Salvar") 
      
Entao sera exibida a mensagem "Campo obrigatorio."
    [Documentation]    Valida mensagem de campo obrigatorio
    Wait For Elements State    xpath=//small[contains(text(), 'obrigat')]    visible    timeout=${DEFAULT_TIMEOUT} 
    


