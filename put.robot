*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
put api
    Create Session    my_session    https://petstore.swagger.io/v2

    ${url}=    Create List    tommy.jpg  
    ${body}=    Create Dictionary
    ...    id=101   
    ...    name=Tommy
    ...    photoUrls=${url}
    ...    status=sold 

    
    ${response}=    PUT On Session    my_session    /pet    json=${body}

    Should Be Equal As Integers    ${response.status_code}    200

    Log    ${response.json()}



    