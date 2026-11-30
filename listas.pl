% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Stefano Casale
%  Carnet: 19-10114
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Verdadero si Comprimida es la codificacion por longitud de corridas de Lista,
% donde cada secuencia consecutiva de un mismo elemento se representa como Elemento-Cantidad.
comprimir([], []).
comprimir([X | Xs], Comprimida) :-
    comprimir_aux(Xs, X, 1, Comprimida).

% comprimir_aux(+Resto, +Actual, +Conteo, ?Comprimida)
% Predicado auxiliar que acumula la cantidad de apariciones consecutivas de Actual.
comprimir_aux([], Actual, Conteo, [Actual-Conteo]).
comprimir_aux([Y | Ys], Actual, Conteo, Comprimida) :-
    Y == Actual,
    NuevoConteo is Conteo + 1,
    comprimir_aux(Ys, Actual, NuevoConteo, Comprimida).
comprimir_aux([Y | Ys], Actual, Conteo, [Actual-Conteo | Resto]) :-
    Y \== Actual,
    comprimir_aux(Ys, Y, 1, Resto).

% expandir(+Comprimida, ?Lista)
