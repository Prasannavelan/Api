*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
post api
    Create Session    my_session    https://petstore.swagger.io/v2

    ${url}=    Create List    tommy.jpg  
    ${body}=    Create Dictionary
    ...    id=102
    ...    name=Tommy
    ...    lastname=tommy    
    ...    photoUrls=${url}    
    ...    status=available 

    
    ${response}=    POST On Session    my_session    /pet    json=${body}

    Should Be Equal As Integers    ${response.status_code}    200

    Log    ${response.json()}



