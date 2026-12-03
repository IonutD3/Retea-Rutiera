
:- begin_tests(dijkstra).

:- use_module('../src/dijkstra').

test(traseu_existent) :-
    cel_mai_scurt_traseu(
        bucuresti,
        cluj,
        _,
        _
    ).

test(distanta_minima) :-
    cel_mai_scurt_traseu(
        bucuresti,
        cluj,
        T,
        D
    ),
    T = [bucuresti, pitesti, sibiu, cluj],
    D =:= 430.

test(start_si_destinatie_identice) :-
    cel_mai_scurt_traseu(
        bucuresti,
        bucuresti,
        [bucuresti],
        0
    ).

test(destinatie_inexistenta, [fail]) :-
    cel_mai_scurt_traseu(
        bucuresti,
        constanta,
        _,
        _
    ).

:- end_tests(dijkstra).
