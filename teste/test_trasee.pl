
:- begin_tests(trasee).

:- use_module('../src/trasee').

test(traseu_existent) :-
    traseu(bucuresti, brasov, T),
    T = [bucuresti|_].

test(traseu_direct) :-
    traseu(bucuresti, ploiesti, [bucuresti, ploiesti]).

test(traseu_corect) :-
    traseu(bucuresti, brasov, T),
    last(T, brasov).

test(fara_orase_repetate) :-
    traseu(bucuresti, cluj, T),
    sort(T, TSortat),
    length(T, N),
    length(TSortat, N).

test(distanta_corecta) :-
    distanta_traseu(
        [bucuresti, ploiesti, brasov],
        D
    ),
    D =:= 170.

test(numar_opriri) :-
    numar_opriri(bucuresti, brasov, N),
    N =:= 1.

test(numar_opriri_acelasi_oras) :-
    numar_opriri(bucuresti, bucuresti, 0).

test(oras_inexistent, [fail]) :-
    traseu(bucuresti, constanta, _).

:- end_tests(trasee).
