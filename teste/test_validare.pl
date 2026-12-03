
:- begin_tests(validare).

:- use_module('../src/baza_date').

test(date_initiale_valide) :-
    date_valide.

test(distanta_negativa, [fail]) :-
    adauga_drum(bucuresti, oradea, -50).

test(distanta_zero, [fail]) :-
    adauga_drum(bucuresti, oradea, 0).

test(oras_inexistent, [fail]) :-
    adauga_drum(bucuresti, constanta, 100).

test(oras_identic, [fail]) :-
    adauga_drum(bucuresti, bucuresti, 50).

test(adaugare_drum_valid) :-
    setup_call_cleanup(
        adauga_drum(bucuresti, oradea, 999),
        drum(bucuresti, oradea, 999),
        retract(drum(bucuresti, oradea, 999))
    ).

:- end_tests(validare).
