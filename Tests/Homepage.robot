*** Settings ***
Resource                    ../Libraries/routes.robot
Test Timeout                ${DEFAULT_TEST_TIMEOUT}
Test Setup                  base.Start Testing        ${URL}
Test Teardown               base.End Testing

*** Test Cases ***
Scenario - Navigate To Registration Menu Cermati
    [Documentation]            Spreadsheet: link_url_scenario
    [Tags]                     homepage       positive

    Navigate To Registration Menu
    Validate User Already In Registration Page
    
Scenario - Navigate To Login Menu Cermati
    [Documentation]            Spreadsheet: link_url_scenario
    [Tags]                     homepage       negative

    Navigate To Login Menu
    Validate User Already In Login Page