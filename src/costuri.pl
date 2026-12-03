
:- module(costuri, [cost_combustibil/5]).

% Calculeaza cantitatea de combustibil si costul estimativ.
%
% Distanta - kilometri
% Consum - litri / 100 km
% Pret - pretul unui litru

cost_combustibil(
    Distanta,
    Consum,
    Pret,
    Litri,
    Cost
) :-
    number(Distanta),
    number(Consum),
    number(Pret),

    Distanta >= 0,
    Consum > 0,
    Pret >= 0,

    Litri is Distanta * Consum / 100,
    Cost is Litri * Pret.
