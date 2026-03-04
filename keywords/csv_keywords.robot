*** Settings ***
Library    CSVLibrary
Library    Collections

*** Keywords ***
Ler Dados CSV
    [Documentation]    Le dados de um arquivo CSV
    [Arguments]    ${arquivo_csv}

    ${dados}=    Read Csv File To List    ${arquivo_csv}
    Log    Dados CSV carregados: ${dados}
    RETURN    ${dados}

Obter Credenciais Sistema
    [Documentation]    Obtem credenciais para um sistema especifico
    [Arguments]    ${sistema}

    ${dados}=    Ler Dados CSV    data/usuarios_teste.csv

    FOR    ${linha}    IN    @{dados}
        ${sistema_csv}=    Get From List    ${linha}    0

        IF    '${sistema_csv}' == '${sistema}'
            ${usuario}=    Get From List    ${linha}    1
            ${senha}=    Get From List    ${linha}    2
            ${credenciais}=    Create Dictionary    usuario=${usuario}    senha=${senha}
            RETURN    ${credenciais}
        END
    END

    Fail    Credenciais nao encontradas para o sistema: ${sistema}
