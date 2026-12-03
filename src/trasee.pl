
:- module(trasee, [
    traseu/3,
    toate_traseele/3,
    distanta_traseu/2,
    numar_opriri/3
]).

:- use_module(baza_date).
:- use_module(conexiuni).

% Gaseste un traseu intre doua localitati.

traseu(Start, Destinatie, Rezultat) :-
    oras(Start),
    oras(Destinatie),
    cale(Start, Destinatie, [Start], Invers),
    reverse(Invers, Rezultat).

% Cazul in care am ajuns la destinatie.

cale(Destinatie, Destinatie, Vizitate, Vizitate).

% Continua cautarea fara a repeta localitatile.

cale(Curent, Destinatie, Vizitate, Rezultat) :-
    legatura(Curent, Urmator, _),
    \+ memberchk(Urmator, Vizitate),
    cale(Urmator, Destinatie, [Urmator|Vizitate], Rezultat).

% Gaseste toate traseele posibile.

toate_traseele(A, B, Rezultate) :-
    findall(
        T,
        traseu(A, B, T),
        Rezultate
    ).

% Calculeaza distanta unui traseu.

distanta_traseu([_], 0).

distanta_traseu([A, B|Rest], Distanta) :-
    legatura(A, B, D),
    distanta_traseu([B|Rest], DistantaRest),
    Distanta is D + DistantaRest.

% Calculeaza numarul minim de opriri.
% Numarul de opriri exclude localitatea de plecare
% si localitatea de destinatie.

numar_opriri(A, A, 0) :-
    oras(A),
    !.

numar_opriri(A, B, NumarMinim) :-
    findall(
        N,
        (
            traseu(A, B, T),
            length(T, L),
            N is L - 2
        ),
        ListaNumere
    ),
    ListaNumere \= [],
    min_list(ListaNumere, NumarMinim).
