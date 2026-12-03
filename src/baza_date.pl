
:- module(baza_date, [
    drum/3,
    oras/1,
    coordonate/3,
    adauga_drum/3,
    date_valide/0
]).

:- dynamic drum/3.

% Reteaua rutiera demonstrativa.
% Distantele sunt exprimate in kilometri.

drum(bucuresti, ploiesti, 60).
drum(bucuresti, cheia, 130).
drum(cheia, sinaia, 35).
drum(ploiesti, sinaia, 65).
drum(ploiesti, brasov, 110).
drum(sinaia, brasov, 45).
drum(brasov, sibiu, 145).
drum(sibiu, cluj, 175).
drum(brasov, cluj, 270).
drum(ploiesti, targoviste, 50).
drum(targoviste, bucuresti, 80).
drum(sibiu, alba_iulia, 75).
drum(alba_iulia, cluj, 100).
drum(cluj, oradea, 155).
drum(sibiu, pitesti, 140).
drum(pitesti, bucuresti, 115).

% Registrul localitatilor acceptate.

oras(bucuresti).
oras(ploiesti).
oras(cheia).
oras(sinaia).
oras(brasov).
oras(sibiu).
oras(cluj).
oras(targoviste).
oras(alba_iulia).
oras(oradea).
oras(pitesti).

% Coordonate geografice demonstrative.
% Format: latitudine, longitudine.

coordonate(bucuresti, 44.4268, 26.1025).
coordonate(ploiesti, 44.9367, 26.0129).
coordonate(cheia, 45.3200, 25.9400).
coordonate(sinaia, 45.3519, 25.5500).
coordonate(brasov, 45.6579, 25.6012).
coordonate(sibiu, 45.7983, 24.1256).
coordonate(cluj, 46.7712, 23.6236).
coordonate(targoviste, 44.9254, 25.4567).
coordonate(alba_iulia, 46.0667, 23.5833).
coordonate(oradea, 47.0465, 21.9189).
coordonate(pitesti, 44.8565, 24.8692).

% Verifica daca un drum introdus este valid.

drum_valid(A, B, D) :-
    ground(A-B-D),
    oras(A),
    oras(B),
    A \== B,
    number(D),
    D > 0.

% Adauga un drum numai daca datele sunt valide
% si nu exista deja o legatura intre cele doua orase.

adauga_drum(A, B, D) :-
    drum_valid(A, B, D),
    \+ drum(A, B, _),
    \+ drum(B, A, _),
    assertz(drum(A, B, D)).

% Verifica toate drumurile existente in baza de date.

date_valide :-
    forall(
        drum(A, B, D),
        drum_valid(A, B, D)
    ).
