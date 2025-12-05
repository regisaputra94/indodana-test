*** Settings ***
Resource    ../Libraries/routes.robot

*** Variables ***
${PHONE}            //input[@id='mobilePhone']
${EMAIL}            //input[@id='email']
${FIRSTNAME}        //input[@id='firstName']
${LASTNAME}         //input[@id='lastName']

${SUBMIT_BTN}       //button[@data-button-name='register-new']

${ALERT_ERROR}      //div[contains(@class,'alert--error')]//div[contains(@class,'alert__text') and contains(text(),'No. Handphone')]


*** Keywords ***
Fill Registration Form
    [Documentation]         Keyword untuk mengisi form registration
    [Arguments]             ${PHONE_NUMBER}=None
    IF    '${PHONE_NUMBER}' == 'None'
        ${PHONE_NUMBER}=    Generate Random Phone
    END

    Fill Text    ${PHONE}        ${PHONE_NUMBER}
    Fill Text    ${EMAIL}        testuser@mail.com
    Fill Text    ${FIRSTNAME}    John
    Fill Text    ${LASTNAME}     Doe
    # Disini terkadang checkbox captchanya muncul tapi tidak mengetahui kondisinya, jadi untuk validasinya tidak saya pasang

Submit Form
    [Documentation]         Keyword untuk mengklik button daftar
    Wait For Elements State    ${SUBMIT_BTN}    enabled    10s
    Click    ${SUBMIT_BTN}
    Sleep    3s

Validate Registration Already Submited
    [Documentation]         Keyword untuk memastikan page sudah berubah
    Wait For Elements State    text=Verifikasi    visible    10s
    Log     ✅ Registration form submitted successfully and page changed.

Validate Alert Error Appear
    [Documentation]         Keyword untuk memastikan page sudah berubah
    Wait For Elements State    ${ALERT_ERROR}    visible    10s
    Log     ❌ Registration failed