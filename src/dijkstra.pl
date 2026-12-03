
:- module(dijkstra, [cel_mai_scurt_traseu/4]).

:- use_module(conexiuni).
:- use_module(baza_date).

% Algoritmul Dijkstra.
% Coada de prioritati este reprezentata printr-o lista sortata
% dupa distanta acumulata.

cel_mai_scurt_traseu(Start, Destinatie, Traseu, Distanta) :-
    oras(Start),
    oras(Destinatie),
    dijkstra(
        [0-[Start]],
        Destinatie,
        [],
        TraseuInvers,
        Distanta
    ),
    reverse(TraseuInvers, Traseu).

% Destinatia a fost extrasa cu distanta minima.

dijkstra(
    [Distanta-[Destinatie|Rest]|_],
    Destinatie,
    _,
    [Destinatie|Rest],
    Distanta
) :-
    !.

% Exploreaza vecinii localitatii curente.

dijkstra(
    [Distanta-[Curent|Rest]|Coada],
    Destinatie,
    Vizitate,
    Traseu,
    Rezultat
) :-
    (
        memberchk(Curent, Vizitate)
    ->
        dijkstra(
            Coada,
            Destinatie,
            Vizitate,
            Traseu,
            Rezultat
        )
    ;
        findall(
            NouaDistanta-[Urmator, Curent|Rest],
            (
                legatura(Curent, Urmator, D),
                D > 0,
                \+ memberchk(Urmator, Vizitate),
                \+ memberchk(Urmator, [Curent|Rest]),
                NouaDistanta is Distanta + D
            ),
            Noi
        ),
        append(Coada, Noi, Lista),
        keysort(Lista, Sortata),
        dijkstra(
            Sortata,
            Destinatie,
            [Curent|Vizitate],
            Traseu,
            Rezultat
        )
    ).
