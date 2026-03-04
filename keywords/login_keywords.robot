*** Settings ***
Library      Browser
Library      String
Variables   ../config/variables.py
# Resource    ../data/usuarioteste.csv
Resource    browser_keywords.robot
Resource    ../resources/common/allure.robot

*** Keywords ***

Verificar E Manter Login
    [Documentation]    Verifica se o usuário está logado e faz re-login se necessário
    ${login_detectado}=    Run Keyword And Return Status    Wait For Elements State    xpath=//*[@id="username"]    visible    timeout=5s
    Run Keyword If    ${login_detectado}    Realizar Login Completo

Realizar Login Completo
    [Documentation]    Executa o processo completo de login
    Log    Detectado redirecionamento para login - fazendo login novamente
    Fill Text    xpath=//*[@id="username"]    29887687812
    Fill Text    xpath=//*[@id="password"]    Zxc06vbn@
    Wait For Elements State    xpath=//*[@id="kc-login"]    visible    timeout=30s
    Browser.Click    xpath=//*[@id="kc-login"]
    Wait For Load State    networkidle
    Sleep    2s

Abertura da Pagina Web Sidejud
     [Documentation]    Abrir pagina de login

    Sleep   2s
    Tirar Screenshot Allure    resultado_xpto

Dado que o usuario abra o link
    [Documentation]    Mapeia o passo de abertura de link para a Keyword real.
    Abertura da Pagina Web Sidejud

Entao sera exibida a pagina Sidejud
     [Documentation]    Validacao que a pagina de login esta correta.
     Wait For Elements State    text="Você está se autenticando em Frontend SIDEJUD"    visible
     Get Text   text="Você está se autenticando em Frontend SIDEJUD"


E clique no campo CPF/CNPJ
    [Documentation]    Clica no campo para garantir foco (opcional, mas comum).
    Wait For Elements State    xpath=//*[@id="username"]    visible    timeout=50s
    Browser.Click    xpath=//*[@id="username"]

Quando digitar o numero do documento valido
    [Documentation]    Preenche o campo CPF/CNPJ com um valor valido (variavel do CSV/Variables).
    Wait For Elements State    xpath=//*[@id="username"]    visible    timeout=30s
    Fill Text    xpath=//*[@id="username"]   29887687812

E digitar a senha correta
    [Documentation]    Preenche o campo Senha com um valor valido.
    Fill Text    xpath=//*[@id="password"]    Zxc06vbn@

E clicar no botao entrar
    [Documentation]    Clica no botao de login.
    Wait For Elements State  xpath=//*[@id="kc-login"]    visible     timeout=30s    
    Browser.Click    xpath=//*[@id="kc-login"]
    Wait For Load State    networkidle

Entao sera exibida a pagina com o texto "Bem vindo(a)"
    [Documentation]    Valida o sucesso do login.
    Wait For Elements State    text="Bem vindo(a),"    visible    timeout=30s
    Get Text    text="Bem vindo(a),"    


# --- Keyword de Login ---

Login valido
    [Documentation]    Keyword de Login que pode ser chamada diretamente.
    Abertura da Pagina Web Sidejud

    E clique no campo CPF/CNPJ
    Quando digitar o numero do documento valido
    E digitar a senha correta
    E clicar no botao entrar


# --- Cenario 02: ---

Dado que o usuario realize o login valido
    [Documentation]    Realiza login se necessário (verifica se já está logado)
    Verificar E Manter Login
    # Se já estiver logado, pula o processo de login
    ${ja_logado}=    Run Keyword And Return Status    Wait For Elements State    text="Bem vindo(a),"    visible    timeout=3s
    IF    not ${ja_logado}
        Executar Processo De Login
    END

Executar Processo De Login
    [Documentation]    Executa o fluxo completo de login
    Dado que o usuario abra o link
    E clique no campo CPF/CNPJ
    Quando digitar o numero do documento valido
    E digitar a senha correta
    E clicar no botao entrar
Quando clicar em ADMINISTRADOR
    Wait For Elements State    css=span.ui-accordion-header-text:has-text("Administrador")    visible     timeout= 5s
    Browser.Click    css=span.ui-accordion-header-text:has-text("Administrador")    
E selecionar Tribunal De Justica Do Estado De Minas Gerais
     Wait For Elements State     xpath=/html/body/app-root/uikit-layout/mat-sidenav-container/mat-sidenav-content/div[2]/app-multi-perfis/div/div/div/p-card/div/div/div/div/p-accordion/div/p-accordiontab[1]/div[2]/div/div/p-radiobutton/div/div[2]    visible     timeout= 5s
     Browser.Click    xpath=/html/body/app-root/uikit-layout/mat-sidenav-container/mat-sidenav-content/div[2]/app-multi-perfis/div/div/div/p-card/div/div/div/div/p-accordion/div/p-accordiontab[1]/div[2]/div/div/p-radiobutton/div/div[2]
           

E clicar no botao CONFIRMAR
     Wait For Elements State    xpath=/html/body/app-root/uikit-layout/mat-sidenav-container/mat-sidenav-content/div[2]/app-multi-perfis/div/div/div/p-card/div/div/div/div/div/button    visible     timeout= 5s
     Browser.Click    xpath=/html/body/app-root/uikit-layout/mat-sidenav-container/mat-sidenav-content/div[2]/app-multi-perfis/div/div/div/p-card/div/div/div/div/div/button         

Entao sera exibida a tela com o titulo da guia
     Wait For Elements State    
    ...    text="Bem vindo(a),"     
    ...    visible    
    ...    timeout=30s
    Get Text    text="Bem vindo(a)," 


