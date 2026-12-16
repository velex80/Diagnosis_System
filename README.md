# Prolog Disease-Diagnosis System

## 1. Introduction

The Prolog Disease-Diagnosis System is a knowledge-based system designed to demonstrate how Prolog can use facts and logical rules to identify possible diseases from reported symptoms.

The system uses two diseases: *H. pylori* infection and pneumonia. It contains disease facts, symptom relationships, certainty factors and diagnostic rules.

## 2. Diseases and Symptoms

The system represents two diseases:

- **H. pylori:** Associated in this educational knowledge base with abdominal pain, bloating, nausea, frequent burping, loss of appetite and indigestion.
- **Pneumonia:** Associated with cough, fever, chest pain, shortness of breath, fatigue and nausea.

Nausea is included in both diseases to demonstrate overlapping symptoms.

## 3. Diagnostic Rules

The system implements two diagnostic approaches.

**Basic diagnostic approach:** Uses the `basic_diagnosis/2` predicate to check whether an individual symptom is associated with a particular disease.

**Recursive diagnostic approach:** Uses `check_symptoms/3` to examine a list of patient symptoms recursively. It identifies matching symptoms and ignores symptoms that do not belong to the disease.

The `diagnose/3` predicate uses these results to determine whether a disease has at least one matching symptom.

## 4. Certainty Factors

Each symptom-disease relationship has an illustrative certainty factor between 0 and 1.

The system calculates an average score by adding the certainty factors of matching symptoms and dividing by the number of matching symptoms.

These values are educational examples, not medically validated probabilities.

## 5. Interactive System

The system uses Prolog's `read/1` predicate to receive patient responses.

It asks questions about available symptoms, collects symptoms answered with `yes`, and passes the collected list to the diagnostic rules.

## 6. Explanation Facility

The explanation facility uses `explain_diagnosis/2` and `explain_symptoms/2` to display the symptoms that contributed to a possible diagnosis and their associated certainty factors.

## 7. Limitation

One limitation is that different diseases can have similar symptoms. Therefore, a patient may receive more than one possible diagnosis. The system also relies on a limited set of predefined symptoms and illustrative certainty values. It cannot replace medical examination, laboratory testing or professional medical advice.

## 8. Conclusion

The project demonstrates how Prolog can represent medical knowledge using facts and rules, perform recursive reasoning, calculate illustrative certainty scores and provide explanations for its conclusions.