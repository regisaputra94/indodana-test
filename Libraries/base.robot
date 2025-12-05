*** Settings ***
Resource                routes.robot

*** Keywords ***
Start Testing
    [Documentation]     Start Testing
    [Arguments]     ${URL}
    New Browser                     ${BROWSER}    headless=${HEADLESS}
    New Context                     # viewport={'width': 1920, 'height': 1080}
    New Page                        ${URL}
    Set Browser Timeout             ${DEFAULT_TIMEOUT}
    Sleep                           ${DELAY}

End Testing
    [Documentation]     End Testing
    Take Screenshot                 ${SCREENSHOT_PATH}
    Close Browser


Generate Random Phone
    [Documentation]     Keyword untuk generate random phone number
    ${rand}=    Generate Random String    8    [NUMBERS]
    ${phone}=   Set Variable    0812${rand}
    [Return]    ${phone}