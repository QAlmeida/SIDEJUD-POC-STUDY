*** Settings ***
Documentation       Suite S7.03 - Adicionar uma linha para cadastro de nova faixa - A partir da terceira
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
TC03 Adicionar Terceira Faixa e Posteriores
    [Documentation]    Verifica se e possivel adicionar linhas para faixas a partir da terceira
    [Tags]    cadastro    tabelair    funcional    positivo
    
    Dado que o usuario realize o login valido
    Quando clicar em ADMINISTRADOR
    E selecionar Tribunal De Justica Do Estado De Minas Gerais
    E clicar no botao CONFIRMAR
    E navegar para tabelas regressivas IR
    Entao sera exibida a tela com o titulo    Pesquisar tabelas regressivas IR
    Quando clicar no botao Editar do primeiro registro
    Entao sera exibida a tela de edicao
    # Adiciona segunda faixa
    Quando desmarcar a checkbox Ultima faixa
    E clicar no botao Adicionar faixa
    E preencher o campo De da segunda faixa com    101
    E preencher o campo a da segunda faixa com    200
    E preencher o campo a da segunda faixa com    200
    # Adiciona terceira faixa
    E clicar no botao Adicionar faixa
    E preencher o campo De da terceira faixa com    201
    E preencher o campo a da terceira faixa com    300
    E clicar no botão    Salvar
    Entao a terceira faixa sera adicionada com sucesso



