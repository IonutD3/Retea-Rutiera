
:- begin_tests(a_star).

:- use_module('../src/a_star').

test(traseu_existent) :-
    cel_mai_scurt_traseu_a_star(
        bucuresti,
        cluj,
        _,
        _
    ).

test(distanta_minima) :-
    cel_mai_scurt_traseu_a_star(
        bucuresti,
        cluj,
        _,
        D
    ),
    D =:= 430.

test(start_si_destinatie_identice) :-
    cel_mai_scurt_traseu_a_star(
        bucuresti,
        bucuresti,
        [bucuresti],
        0
    ).

test(destinatie_inexistenta, [fail]) :-
    cel_mai_scurt_traseu_a_star(
        bucuresti,
        constanta,
        _,
        _
    ).

test(euristica_valida) :-
    euristica_valida.

test(distanta_geografica_pozitiva) :-
    distanta_geografica(
        bucuresti,
        cluj,
        D
    ),
    D > 0.

:- end_tests(a_star).
