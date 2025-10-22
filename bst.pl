% =====================================
% ÁRBOL BINARIO DE BÚSQUEDA (BST)
% =====================================

% Caso base: insertar en un árbol vacío crea un nuevo nodo
insertar(X, nil, arbol(X, nil, nil)).

% Caso 1: insertar a la izquierda si X es menor que la raíz
insertar(X, arbol(Y, Izq, Der), arbol(Y, NuevoIzq, Der)) :-
    X @< Y,                      % @< compara alfabéticamente o numéricamente
    insertar(X, Izq, NuevoIzq).

% Caso 2: insertar a la derecha si X es mayor que la raíz
insertar(X, arbol(Y, Izq, Der), arbol(Y, Izq, NuevoDer)) :-
    X @> Y,
    insertar(X, Der, NuevoDer).

% Caso 3: si X es igual a Y, no se inserta (evita duplicados)
insertar(X, arbol(X, Izq, Der), arbol(X, Izq, Der)).

% =====================================
% Recorrido en orden (para ver el resultado)
% =====================================
inorden(nil, []).
inorden(arbol(X, Izq, Der), L) :-
    inorden(Izq, L1),
    inorden(Der, L2),
    append(L1, [X|L2], L).
