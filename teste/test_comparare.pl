
:- begin_tests(comparare).

:- use_module('../src/comparare').

test(aceeasi_distanta) :-
    compara_algoritmi(
        bucuresti,
        cluj,
        _,
        DD,
        _,
        _,
        DA,
        _
    ),
    DD =:= DA.

test(ambii_algoritmi_gasesc_430_km) :-
    compara_algoritmi(
        bucuresti,
        cluj,
        _,
        DD,
        _,
        _,
        DA,
        _
    ),
    DD =:= 430,
    DA =:= 430.

:- end_tests(comparare).
