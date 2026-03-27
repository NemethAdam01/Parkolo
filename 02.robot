*** Settings ***
Library    Selenium2Library
Library    Collections        
Resource    login.robot

*** Test Cases ***
Uj autok felvitele
    Login
    Sleep    2s
    Click Element    id:cars-navbarlink
    Sleep    1s
    Click Element    class:add-button
    Sleep    1s
    Input Text    id:brand    Skoda
    Input Text    id:model    Octavia
    Input Text    id:year    2015
    Input Text    id:licensePlate    ABC-123
    Click Element    class:submit-button
    Sleep    2s
    Page Should Contain    Skoda Octavia

