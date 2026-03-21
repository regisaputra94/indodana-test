*** Settings ***
Resource                    ../Libraries/routes.robot
Test Timeout                ${DEFAULT_TEST_TIMEOUT}
Test Setup                  base.Start Testing        ${URL}
Test Teardown               base.End Testing

*** Test Cases ***
Scenario - Registration New Member Cermati
    [Documentation]            Spreadsheet: link_url_scenario
    [Tags]                     registration       positive
    
    Navigate To Registration Menu
    Validate User Already In Registration Page
    Fill Registration Form
    Submit Form
    Validate Registration Already Submited
    

Scenario - Registration Exists Member Cermati
    [Documentation]            Spreadsheet: link_url_scenario
    [Tags]                     registration       negative
    
    Navigate To Registration Menu
    Validate User Already In Registration Page
    Fill Registration Form      081211528061
    Submit Form
    Validate Alert Error Appear