% ====== Definición del árbol ======
mi_arbol(
    arbol(a,
        arbol(b,
            arbol(d, nil, nil),
            arbol(e, nil, nil)
        ),
        arbol(c, nil, nil)
    )
).

% ====== Verificar si es árbol ======
es_arbol(nil).
es_arbol(arbol(_, Izq, Der)) :-
    es_arbol(Izq),
    es_arbol(Der).

% ====== Recorridos ======
inorden(nil, []).
inorden(arbol(X, Izq, Der), L) :-
    inorden(Izq, L1),
    inorden(Der, L2),
    append(L1, [X|L2], L).

preorden(nil, []).
preorden(arbol(X, Izq, Der), L) :-
    preorden(Izq, L1),
    preorden(Der, L2),
    append([X|L1], L2, L).

postorden(nil, []).
postorden(arbol(X, Izq, Der), L) :-
    postorden(Izq, L1),
    postorden(Der, L2),
    append(L1, L2, L3),
    append(L3, [X], L).

% ====== Búsqueda ======
buscar(X, arbol(X, _, _)).
buscar(X, arbol(_, Izq, _)) :- buscar(X, Izq).
buscar(X, arbol(_, _, Der)) :- buscar(X, Der).
