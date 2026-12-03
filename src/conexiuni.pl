
:- module(conexiuni, [legatura/3]).

:- use_module(baza_date).

% Drumurile pot fi parcurse in ambele sensuri.

legatura(A, B, D) :-
    drum(A, B, D).

legatura(A, B, D) :-
    drum(B, A, D).
