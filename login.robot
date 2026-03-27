***Settings ***
Library    Selenium2Library

*** Keywords ***
Login
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Click Element    class:primary
    Wait Until Element Is Visible    id:email
    Input Text    id:email    nemeth.adam@diak.szbi-pg.hu
    Input Password    id:password    asdasd123
    Click Element    id:login-button
