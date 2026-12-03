
:- module(a_star, [
    cel_mai_scurt_traseu_a_star/4,
    distanta_geografica/3,
    euristica_valida/0
]).

:- use_module(baza_date).
:- use_module(conexiuni).

raza_pamantului(6371).

radiani(Grade, Radiani) :-
    Radiani is Grade * pi / 180.

% Calculeaza distanta geografica folosind formula Haversine.

distanta_geografica(A, B, Distanta) :-
    coordonate(A, Lat1, Lon1),
    coordonate(B, Lat2, Lon2),

    radiani(Lat1, RLat1),
    radiani(Lat2, RLat2),
    radiani(Lon1, RLon1),
    radiani(Lon2, RLon2),

    DeltaLat is RLat2 - RLat1,
    DeltaLon is RLon2 - RLon1,

    H0 is
        sin(DeltaLat / 2) ** 2 +
        cos(RLat1) * cos(RLat2) *
        sin(DeltaLon / 2) ** 2,

    H is min(1.0, max(0.0, H0)),

    C is 2 * atan2(sqrt(H), sqrt(1 - H)),

    raza_pamantului(Raza),
    Distanta is Raza * C.

% Euristica A* este distanta in linie dreapta pana la destinatie.

euristica(A, B, H) :-
    distanta_geografica(A, B, H).

% Verifica daca fiecare muchie are un cost cel putin egal
% cu distanta geografica dintre capetele sale.
% Aceasta conditie permite folosirea euristicii Haversine
% ca euristica consistenta pentru reteaua definita.

euristica_valida :-
    forall(
        baza_date:drum(A, B, D),
        (
            distanta_geografica(A, B, H),
            D >= H
        )
    ).

cel_mai_scurt_traseu_a_star(
    Start,
    Destinatie,
    Traseu,
    Distanta
) :-
    oras(Start),
    oras(Destinatie),
    euristica_valida,
    euristica(Start, Destinatie, H),
    dijkstra_a_star(
        [H-(0-[Start])],
        Destinatie,
        [],
        TraseuInvers,
        Distanta
    ),
    reverse(TraseuInvers, Traseu).

% Destinatia a fost extrasa cu prioritatea minima.

dijkstra_a_star(
    [_-(Distanta-[Destinatie|Rest])|_],
    Destinatie,
    _,
    [Destinatie|Rest],
    Distanta
) :-
    !.

% Exploreaza vecinii si calculeaza f(n) = g(n) + h(n).

dijkstra_a_star(
    [_-(Distanta-[Curent|Rest])|Coada],
    Destinatie,
    Vizitate,
    Traseu,
    Rezultat
) :-
    (
        memberchk(Curent, Vizitate)
    ->
        dijkstra_a_star(
            Coada,
            Destinatie,
            Vizitate,
            Traseu,
            Rezultat
        )
    ;
        findall(
            F-(NouaDistanta-[Urmator, Curent|Rest]),
            (
                legatura(Curent, Urmator, D),
                D > 0,
                \+ memberchk(Urmator, Vizitate),
                \+ memberchk(Urmator, [Curent|Rest]),

                NouaDistanta is Distanta + D,

                euristica(Urmator, Destinatie, H),
                F is NouaDistanta + H
            ),
            Noi
        ),

        append(Coada, Noi, Lista),
        keysort(Lista, Sortata),

        dijkstra_a_star(
            Sortata,
            Destinatie,
            [Curent|Vizitate],
            Traseu,
            Rezultat
        )
    ).
