% Declaracion del predicado dinamico
:- dynamic estudiante/2.

% Hechos iniciales de la base de datos
estudiante('Daniela', diseno).
estudiante('Mario', programacion).
estudiante('Pablo', derecho).


% Consultar todos los estudiantes registrados
listar_estudiantes :- 
    writeln('---Lista de estudiantes---'),
    estudiante(Nombre, Curso),
    format('~w cursa ~w~n', [Nombre, Curso]),
    fail.
listar_estudiantes.


% Agregar un nuevo estudiante
agregar_estudiante(Nombre, Curso) :-
    assert(estudiante(Nombre, Curso)),
    format('Se ha agreado el estudiante ~w en el curso ~w~n', [Nombre, Curso]).
% agregar_estudiante('Canjura', declarativa).


% Eliminar un estudiante por nombre
eliminar_estudiante(Nombre) :- 
    retract(estudiante(Nombre, Curso)),
    format('Se ha eliminado al estudiante ~w de ~w~n', [Nombre, Curso]),
    !.


% Eliminar todos los estudiante
eliminar_todos :-
    retractall(estudiante(_, _)),
    writeln('Todos los estudiantes han sido eliminados de la base').


% Actualizar el curso de un estudiante
actualizar_curso(Nombre, NuevoCurso) :-
    retract(estudiante(Nombre, _)),
    assert(estudiante(Nombre, NuevoCurso)),
    format('Se ha actualizado el curso de ~w a ~w~n', [Nombre, NuevoCurso]),
    !.


% Agregar solo si no existe
agregar_unico(Nombre, Curso) :-
    ( estudiante(Nombre, Curso)
    -> format('El estudiante ~w ya esta inscrito en ~w~n', [Nombre, Curso])      
    ;  assert(estudiante(Nombre, Curso)),
       format('Se ha agregado a ~w en ~w~n', [Nombre, Curso])
    ).
