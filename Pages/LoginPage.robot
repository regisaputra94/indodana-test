*** Settings ***
Resource    ../Libraries/routes.robot

*** Variables ***
${loginTitle_loginPage}             //h1[normalize-space()="Masuk"    ]

*** Keywords ***

Validate User Already In Login Page
    [Documentation]         Keyword untuk memastikan user sudah berada di halaman login
    Wait For Elements State    ${loginTitle_loginPage}    visible    10s
    Log     ✅ User already in login page.
