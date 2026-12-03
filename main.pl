
:- use_module('src/baza_date').
:- use_module('src/trasee').
:- use_module('src/dijkstra').
:- use_module('src/a_star').
:- use_module('src/costuri').
:- use_module('src/comparare').

% Afiseaza toate localitatile disponibile.

afiseaza_orase :-
    setof(Oras, baza_date:oras(Oras), Orase),
    writeln('Localitati disponibile:'),
    maplist(writeln, Orase).

% Afiseaza toate traseele posibile.

afiseaza_trasee(A, B) :-
    (
        trasee:toate_traseele(A, B, Rezultate),
        Rezultate \= []
    ->
        maplist(writeln, Rezultate)
    ;
        writeln('Nu exista traseu intre aceste localitati.')
    ).

% Afiseaza cel mai scurt traseu folosind Dijkstra.

afiseaza_traseul_optim(A, B) :-
    (
        dijkstra:cel_mai_scurt_traseu(A, B, T, D)
    ->
        format('Traseu optim: ~w~n', [T]),
        format('Distanta totala: ~w km~n', [D])
    ;
        writeln('Nu a fost gasit niciun traseu.')
    ).

% Afiseaza cel mai scurt traseu folosind A*.

afiseaza_traseul_a_star(A, B) :-
    (
        a_star:cel_mai_scurt_traseu_a_star(A, B, T, D)
    ->
        format('Traseu optim A*: ~w~n', [T]),
        format('Distanta totala: ~w km~n', [D])
    ;
        writeln('Nu a fost gasit niciun traseu sau euristica nu este valida.')
    ).

% Compara Dijkstra si A*.

compara_trasee(A, B) :-
    comparare:afiseaza_comparatie(A, B).

% Calculeaza costul combustibilului.

afiseaza_cost(Distanta, Consum, Pret) :-
    (
        costuri:cost_combustibil(
            Distanta,
            Consum,
            Pret,
            Litri,
            Cost
        )
    ->
        format('Combustibil necesar: ~2f litri~n', [Litri]),
        format('Cost estimativ: ~2f~n', [Cost])
    ;
        writeln('Date invalide pentru calculul costului.')
    ).

% Verifica datele din baza de date.

verifica_date :-
    (
        baza_date:date_valide
    ->
        writeln('Baza de date este valida.')
    ;
        writeln('Baza de date contine erori.')
    ).

% Verifica daca euristica A* este valida.

verifica_euristica :-
    (
        a_star:euristica_valida
    ->
        writeln('Euristica A* este valida.')
    ;
        writeln('Euristica A* nu este valida.')
    ).
