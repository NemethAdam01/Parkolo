*** Settings ***
Library    Selenium2Library
Library    Collections        
Resource    login.robot

*** Test Cases ***
Login Test
    Login

Sikertelen login
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Click Element    class:primary
    Wait Until Element Is Visible    id:email
    Input Text    id:email    nemeth.adam@diak.szbi-pg.hu
    Input Password    id:password    asdasd
    Click Element    id:login-button
    Sleep    1s
    Page Should Contain    Invalid email or password

Login nem letezo felhasznaloval
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Click Element    class:primary
    Wait Until Element Is Visible    id:email
    Input Text    id:email    asdasd@gmail.com
    Input Password    id:password    asdasd
    Click Element    id:login-button
    Sleep    1s
    Page Should Contain    Invalid email or password

Login uresen
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Click Element    class:primary
    Wait Until Element Is Visible    id:email
    Click Element    id:login-button
    Sleep    2s
    Page Should Contain    Kérjük, töltse ki ezt a mezőt

Vedett oldalak ellenorzese
    login
    Sleep    2s
    Click Element   class:logout-button
    Sleep    1s
    Page Should Not Contain    Autóim





