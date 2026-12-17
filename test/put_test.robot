
# *** Settings ***
# Library    RequestsLibrary

# *** Test Cases ***
# Test PUT API

#     ${body}=    Create Dictionary    
#     ...    id=44
#     ...    name=Blue Top
#     ...    price=Rs. 502
#     ...    brand=Polo

#     ${response}=    PUT
#     ...     https://automationexercise.com/api/brandsList
#     ...    json=${body}

#     Should Be Equal As Integers    ${response.status_code}    200

#     Log    ${response.json()}
*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Test Cases ***
Update Product Using PUT API
    Create Session    put_session    https://automationexercise.com
    ${response}=    PUT On Session   put_session
    ...    /api/brandsList
    ...    expected_status=200
    Log    ${response.status_code}
    Log    ${response.text}