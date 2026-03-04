*** Settings ***
Documentation       Suite S7.02 - Adicionar a segunda linha para cadastro da segunda faixa
Variables           ../../config/variables.py
Resource            ../../keywords/browser_keywords.robot
Resource            ../../keywords/login_keywords.robot
Resource            ../../keywords/validation_keywords.robot
Resource            ../../keywords/cadastrotabelair_keywords.robot
Resource            ../../keywords/telacadastroferiado_keywords.robot
Resource            ../../resources/common/allure.robot


Test Setup    Abrir Browser
Test Teardown    Fechar Browser

*** Test Cases ***
TC02 Adicionar Segunda Linha para Cadastro
    [Documentation]    Verifica se e possivel adicionar uma segunda linha para cadastro da segunda faixa
    [Tags]    cadastro    tabelair    funcional    positivo

    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegar para tabelas regressivas IR
    Entao sera exibida a tela com o titulo    Pesquisar tabelas regressivas IR
    Quando clicar no botao Editar do primeiro registro
    Entao sera exibida a tela de edicao
    E o campo da primeira faixa esteja visivel
    E preencher a primeira faixa com valores validos
    Quando desmarcar o checkbox Ultima faixa da primeira faixa
    E preencher o campo "a"
    Quando clicar no botao Adicionar Faixa para adicionar segunda linha
    E o campo da segunda faixa esteja visivel
    E preencher o campo "a" da segunda faixa com valores superiores ao valor do campo "De"
    E preencher o campo "alíquota" da segunda faixa com um valor valido
    E clicar novamente no checkbox "Ultima faixa" para marcá-lo
    E clicar no botão    Salvar
    Entao a segunda faixa sera adicionada com sucesso
    E será exibida uma mensagem de confirmação


