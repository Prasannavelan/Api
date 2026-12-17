*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
Delete Pet 
    Create Session    my_session    https://petstore.swagger.io/v2

    ${response}=    DELETE On Session    my_session    /pet/101

    Should Be Equal As Integers    ${response.status_code}    200

    Log    ${response.json()}