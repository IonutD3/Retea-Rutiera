
:- module(comparare, [
    compara_algoritmi/8,
    afiseaza_comparatie/2
]).

:- use_module(dijkstra).
:- use_module(a_star).

% Compara distanta si timpul de executie al algoritmilor.

compara_algoritmi(
    Start,
    Destinatie,
    TraseuD,
    DistantaD,
    TimpD,
    TraseuA,
    DistantaA,
    TimpA
) :-
    statistics(cputime, InceputD),

    cel_mai_scurt_traseu(
        Start,
        Destinatie,
        TraseuD,
        DistantaD
    ),

    statistics(cputime, SfarsitD),
    TimpD is SfarsitD - InceputD,

    statistics(cputime, InceputA),

    cel_mai_scurt_traseu_a_star(
        Start,
        Destinatie,
        TraseuA,
        DistantaA
    ),

    statistics(cputime, SfarsitA),
    TimpA is SfarsitA - InceputA.

% Afiseaza rezultatele comparatiei.

afiseaza_comparatie(Start, Destinatie) :-
    compara_algoritmi(
        Start,
        Destinatie,
        TraseuD,
        DistantaD,
        TimpD,
        TraseuA,
        DistantaA,
        TimpA
    ),

    writeln('========== DIJKSTRA =========='),
    format('Traseu: ~w~n', [TraseuD]),
    format('Distanta: ~2f km~n', [DistantaD]),
    format('Timp executie: ~6f secunde~n', [TimpD]),

    writeln('========== A* =========='),
    format('Traseu: ~w~n', [TraseuA]),
    format('Distanta: ~2f km~n', [DistantaA]),
    format('Timp executie: ~6f secunde~n', [TimpA]),

    writeln('========== COMPARATIE =========='),

    (
        DistantaD =:= DistantaA
    ->
        writeln('Rezultat: distantele sunt egale.')
    ;
        writeln('Atentie: distantele sunt diferite!')
    ).
