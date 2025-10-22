% ==========================================
% 📘 CLASE 6: CASO BASE Y CASO GENERAL
% ==========================================

% -------- Factorial --------
factorial(0, 1).  % Caso base
factorial(N, F) :-  % Caso general
    N > 0,
    N1 is N - 1,
    factorial(N1, F1),
    F is N * F1.

% -------- Longitud de una lista --------
longitud([], 0).  % Caso base
longitud([_|T], N) :-  % Caso general
    longitud(T, N1),
    N is N1 + 1.

% -------- Suma de elementos de una lista --------
suma([], 0).  % Caso base
suma([H|T], S) :-  % Caso general
    suma(T, S1),
    S is H + S1.

% -------- Pertenencia (miembro) --------
miembro(X, [X|_]).  % Caso base
miembro(X, [_|T]) :-  % Caso general
    miembro(X, T).

% -------- Invertir una lista --------
invertir([], []).  % Caso base
invertir([H|T], R) :-  % Caso general
    invertir(T, RT),
    append(RT, [H], R).
