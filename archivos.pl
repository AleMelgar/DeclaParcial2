:- dynamic persona/2.

% Escribir en un archivo y crearlo (modo write)
crear_archivo :-
    open('salida.txt', write, Stream),
    writeln(Stream, 'Registro de datos del sistema: '),
    writeln(Stream, '-------------------------------'),
    format(Stream, 'Usuario: ~w~n', ['Daniela']),
    format(Stream, 'Edad: ~d~n', [23]),
    close(Stream),
    writeln('Archivo creado y cerrado correctamente.').


% Leer archivo linea por linea (texto)
leer_archivo :- 
    open('salida.txt', read, Stream),
    repeat,
        read_line_to_string(Stream, Linea),
        (   Linea == end_of_file
        ->  writeln('--- Fin del archivo ---'), !
        ;   writeln(Linea),
            fail
        ),
    close(Stream).
    
        
% Leer archivos Prolog desde un archivo
cargar_personas :- 
    open('datos.txt', read, Stream),
    cargar(Stream), 
    close(Stream).

cargar(Stream) :-
    read(Stream, Termino),
    (   Termino == end_of_file
    ->  true
    ;   assert(Termino),
        cargar(Stream)
    ).
    

% Actualizar archivo
actualizar_arhivo(Nombre, Mensaje) :- 
    open(Nombre, append, Stream),
    format(Stream, 'Actualizacion ~w~n ', [Mensaje]),
    close(Stream),
    writeln('Archivo actualizado correctamente. ').
    

% Escritura condicional

guardar_nota(Estudiante, Nota) :- 
    (   Nota >= 0, Nota =< 10 
    ->  open('notas.txt', append, Stream),
        format(Stream, 'Estudiante ~w | Nota ~w~n', [Estudiante, Nota]),
        close(Stream),
        format('Nota registrada para ~w~n', [Estudiante])
    ;   format('Nota invalida para ~w: ~w debe ser entre 0-10.', [Estudiante, Nota])
    ).


% EJEMPLO 2

:- dynamic producto/2.

% Base inicial
producto('Laptop', 750).
producto('Mouse', 25).
producto('Teclado', 45).


% Guardar toda la base en un archivo
guardar_productos :-
    open('productos.txt', write, Stream),
    forall(producto(Nombre, Precio),
            format(Stream, 'Producto ~w | Precio ~w~n', [Nombre, Precio])),
    close(Stream),
    writeln('Archivo "productos.txt" actualizado con exito. ').


% Actualizar un producto y volver a guardar el archivo
actualizar_precio(Nombre, NuevoPrecio) :-
    retract(producto(Nombre, _)),
    assert(producto(Nombre, NuevoPrecio)),
    guardar_productos.
    