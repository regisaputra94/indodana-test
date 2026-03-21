*** Settings ***
Resource    ../Libraries/routes.robot

*** Variables ***
${registrationButton_homepage}         a[href="/app/gabung?target=/"]
${loginButton_homepage}                a[href="/app/login?target=/"]

*** Keywords ***
Navigate To Registration Menu
    [Documentation]         Keyword untuk mengklik button daftar di homepage
    Wait For Elements State    ${registrationButton_homepage}    visible    10s
    Click    ${registrationButton_homepage}
    # This keyword is only to ensure that the user is directed to the registration page

Navigate To Login Menu
    [Documentation]         Keyword untuk mengklik button login di homepage
    Wait For Elements State    ${loginButton_homepage}    visible    10s
    Click    ${loginButton_homepage}
    # This keyword is only to ensure that the user is directed to the login page

