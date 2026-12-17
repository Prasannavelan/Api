*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
get api
    Create Session    my_session    https://automationexercise.com
    ${response}=    GET On Session    my_session
    ...    /api/brandsList
    ...    expected_status=200

    Log    ${response.status_code}
    Log    ${response.json()}

    Should Be Equal As Integers    ${response.status_code}    200
