*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
patch api
    Create Session    my_session    https://petstore.swagger.io/v2

    ${body}=    Create Dictionary    phonenumber=78944561
    
    ${response}=    PATCH On Session    my_session    /pet/107    json=${body}

    Should Be Equal As Integers    ${response.status_code}    200

    Log    ${response.json()}



