*** Settings ***
Variables           ../config/variables.py
Resource            ../keywords/browser_keywords.robot
Resource            ../keywords/login_keywords.robot

*** Test Cases ***
Test With Login
    Abrir Browser
    Dado que o usuario realize o login valido
    Sleep    0.3s
    Fechar Browser
