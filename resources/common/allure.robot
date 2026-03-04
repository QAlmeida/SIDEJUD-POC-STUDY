*** Settings ***
Library    AllureLibrary    WITH NAME    Allure

*** Keywords ***
Configurar Teste Allure
    [Documentation]    Configuracao simples por teste para Allure.
    Log    🧪 Iniciando teste...    console=True

Finalizar Teste Allure
    [Documentation]    Finalizacao simples por teste para Allure.
    Log    ✅ Finalizando teste...    console=True

Tirar Screenshot Allure
    [Documentation]    Captura screenshot e anexa ao Allure como PNG.
    [Arguments]    ${nome_base}=${NONE}
    TRY
        IF    '${nome_base}' == '${NONE}'
            ${timestamp}=    Get Time    result_format=%Y%m%d_%H%M%S
            ${nome_base}=    Set Variable    screenshot_${timestamp}
        END
        ${output_dir}=    Set Variable    ${OUTPUT DIR}
        ${filepath}=    Set Variable    ${output_dir}${/}${nome_base}.png
        Take Screenshot    ${filepath}
        Allure.Attach File    ${filepath}    name=${nome_base}    attachment_type=PNG
        Log    🖼️ Screenshot anexada ao Allure: ${filepath}    console=True
    EXCEPT    AS    ${err}
        Log    ⚠️ Falha ao capturar/anexar screenshot: ${err}    console=True
    END

Tirar Screenshot Simples
    [Documentation]    Captura screenshot local sem anexar ao Allure.
    [Arguments]    ${nome_base}=${NONE}
    IF    '${nome_base}' == '${NONE}'
        ${timestamp}=    Get Time    result_format=%Y%m%d_%H%M%S
        ${nome_base}=    Set Variable    screenshot_${timestamp}
    END
    ${output_dir}=    Set Variable    ${OUTPUT DIR}
    ${filepath}=    Set Variable    ${output_dir}${/}${nome_base}.png
    Capture Page Screenshot    ${filepath}
    Log    🖼️ Screenshot salva em: ${filepath}    console=True