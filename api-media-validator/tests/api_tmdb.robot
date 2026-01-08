*** Settings ***
Documentation    Validation API pour les métadonnées de films.
Library          RequestsLibrary
Library          Collections

*** Variables ***
${BASE_URL}      https://api.themoviedb.org/3
${API_KEY}       f3cd1759d696ce61cf1500d820a9267c
${MOVIE_ID}      550    # Fight Club

*** Test Cases ***
Verifier Reponse API Film
    [Documentation]    Vérifie le code 200 et la présence des clés JSON critiques.
    [Tags]             API
    
    Create Session    tmdb    ${BASE_URL}    verify=True
    ${response}=      GET On Session    tmdb    /movie/${MOVIE_ID}    params=api_key=${API_KEY}
    
    # Validation Technique
    Status Should Be  200    ${response}
    
    # Validation Métier (Data Integrity)
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    original_title
    Dictionary Should Contain Key    ${json}    overview
    Should Be Equal As Strings       ${json}[original_title]    Fight Club

Verifier Performance API
    [Documentation]    Le temps de réponse doit être inférieur à 500ms.
    [Tags]             Performance
    
    Create Session    tmdb    ${BASE_URL}
    ${response}=      GET On Session    tmdb    /movie/${MOVIE_ID}    params=api_key=${API_KEY}
    
    # Si l'API est trop lente, ça fail (Critique pour le streaming)
    Should Be True    ${response.elapsed.total_seconds()} < 0.5