
% ============================================================
% PROLOG DISEASE-DIAGNOSIS SYSTEM
% Diseases: H. pylori and Pneumonia
% ============================================================

:- use_module(library(lists)).

% ============================================================
% 1. DISEASE FACTS
% ============================================================

disease(h_pylori).
disease(pneumonia).


% ============================================================
% 2. SYMPTOM FACTS AND CERTAINTY FACTORS
% ============================================================

% symptom(Disease, Symptom, Certainty_Factor).

% H. PYLORI SYMPTOMS
symptom(h_pylori, abdominal_pain, 0.9).
symptom(h_pylori, bloating, 0.8).
symptom(h_pylori, nausea, 0.7).
symptom(h_pylori, frequent_burping, 0.8).
symptom(h_pylori, loss_of_appetite, 0.7).
symptom(h_pylori, indigestion, 0.9).

% PNEUMONIA SYMPTOMS
symptom(pneumonia, cough, 0.9).
symptom(pneumonia, fever, 0.9).
symptom(pneumonia, chest_pain, 0.9).
symptom(pneumonia, shortness_of_breath, 1.0).
symptom(pneumonia, fatigue, 0.8).
symptom(pneumonia, nausea, 0.5).


% ============================================================
% 3. RECURSIVE DIAGNOSTIC APPROACH
% ============================================================

% Base case: No symptoms remain to be checked.
check_symptoms(_, [], []).

% Recursive case: Symptom matches the disease.
check_symptoms(Disease, [Symptom|Rest], [Symptom|Matched]) :-
    symptom(Disease, Symptom, _),
    check_symptoms(Disease, Rest, Matched).

% Recursive case: Symptom does not match the disease.
check_symptoms(Disease, [Symptom|Rest], Matched) :-
    \+ symptom(Disease, Symptom, _),
    check_symptoms(Disease, Rest, Matched).

% Diagnose a disease using a patient's symptoms.
diagnose(Disease, PatientSymptoms, MatchedSymptoms) :-
    disease(Disease),
    check_symptoms(Disease, PatientSymptoms, MatchedSymptoms),
    MatchedSymptoms \= [].


% ============================================================
% 4. BASIC DIAGNOSTIC APPROACH
% ============================================================

% Check whether one symptom belongs to a disease.
basic_diagnosis(Disease, Symptom) :-
    disease(Disease),
    symptom(Disease, Symptom, _).


% ============================================================
% 5. CERTAINTY FACTOR CALCULATIONS
% ============================================================

% Collect certainty factors for matching symptoms.
matching_certainties(_, [], []).

% Symptom matches the disease.
matching_certainties(Disease, [Symptom|Rest], [CF|CFs]) :-
    symptom(Disease, Symptom, CF),
    matching_certainties(Disease, Rest, CFs).

% Symptom does not match the disease.
matching_certainties(Disease, [Symptom|Rest], CFs) :-
    \+ symptom(Disease, Symptom, _),
    matching_certainties(Disease, Rest, CFs).

% Calculate the average certainty factor.
certainty_score(Disease, PatientSymptoms, AverageCF) :-
    disease(Disease),
    matching_certainties(Disease, PatientSymptoms, CFs),
    CFs \= [],
    sum_list(CFs, Total),
    length(CFs, Count),
    AverageCF is Total / Count.


% ============================================================
% 6. INTERACTIVE PATIENT QUESTIONING SYSTEM
% ============================================================

% Ask the patient about each available symptom.
ask_patient_symptoms([], []).

ask_patient_symptoms([Symptom|Rest], PatientSymptoms) :-
    format('Do you have ~w? (yes/no): ', [Symptom]),
    read(Answer),

    ( memberchk(Answer, [yes, no]) ->
        ( Answer == yes ->
            PatientSymptoms = [Symptom|Remaining]
        ;
            PatientSymptoms = Remaining
        ),
        ask_patient_symptoms(Rest, Remaining)

    ;
        write('Invalid answer. Please enter yes. or no.'), nl,
        ask_patient_symptoms([Symptom|Rest], PatientSymptoms)
    ).

% Start the interactive diagnosis system.
start_diagnosis :-
    nl,
    write('===================================='), nl,
    write('       DISEASE DIAGNOSIS SYSTEM'), nl,
    write('===================================='), nl,

    setof(S, D^CF^symptom(D, S, CF), Symptoms),

    write('Please answer the following questions.'), nl,
    write('Enter yes. or no. after each question.'), nl,
    nl,

    ask_patient_symptoms(Symptoms, PatientSymptoms),

    nl,
    write('Your reported symptoms: '),
    write(PatientSymptoms), nl,
    nl,

    show_diagnosis(PatientSymptoms).


% ============================================================
% 7. DIAGNOSIS DISPLAY
% ============================================================

% Collect all possible diagnoses.
show_diagnosis(PatientSymptoms) :-
    findall(
        result(Disease, Matched, Score),
        (
            diagnose(Disease, PatientSymptoms, Matched),
            certainty_score(Disease, PatientSymptoms, Score)
        ),
        Results
    ),

    ( Results == [] ->
        write('No possible disease matched the reported symptoms.'),
        nl
    ;
        display_diagnoses(Results)
    ).

% Display each possible diagnosis.
display_diagnoses([]).

display_diagnoses([result(Disease, Matched, Score)|Rest]) :-
    Percentage is Score * 100,

    format('Possible disease: ~w~n', [Disease]),
    format('Matching symptoms: ~w~n', [Matched]),
    format('Average certainty score: ~2f%~n~n',
           [Percentage]),

    display_diagnoses(Rest).


% ============================================================
% 8. EXPLANATION FACILITY
% ============================================================

% Explain why a disease was suggested.
explain_diagnosis(Disease, PatientSymptoms) :-
    diagnose(Disease, PatientSymptoms, MatchedSymptoms),

    nl,
    format('Explanation for ~w:~n', [Disease]),

    write('The following symptoms contributed to this result:'),
    nl,

    explain_symptoms(Disease, MatchedSymptoms),

    certainty_score(Disease, PatientSymptoms, Score),

    Percentage is Score * 100,

    format('Average illustrative certainty score: ~2f%~n',
           [Percentage]).

% Recursively explain each matching symptom.
explain_symptoms(_, []).

explain_symptoms(Disease, [Symptom|Rest]) :-
    symptom(Disease, Symptom, CF),

    format('- ~w (certainty factor: ~2f)~n',
           [Symptom, CF]),

    explain_symptoms(Disease, Rest).
