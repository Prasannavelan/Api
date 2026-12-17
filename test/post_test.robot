*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
Test Search Product API
    Create Session    my_session    https://dummyjson.com

    ${body}=    Create Dictionary    username=emilys    password=emilyspass

    ${response}=    POST On Session    my_session    /auth/login    json=${body}

    Log    ${response.json()}


