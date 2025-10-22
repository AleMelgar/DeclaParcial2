% ==========================================
% 📘 SISTEMA DE ESTUDIANTES EN PROLOG
% Basado en la clase 8: Incorporación dinámica de conocimiento
% ==========================================

% 1️⃣ Declaración dinámica
% Esto permite modificar los hechos en tiempo de ejecución
:- dynamic estudiante/2.
% estudiante(Nombre, Curso).

% Hechos iniciales (base de conocimiento)
estudiante('Ana', programacion).
estudiante('Luis', logica).
estudiante('Carlos', declarativa).

% ==========================================
% 2️⃣ Listar todos los estudiantes
% ==========================================
listar_estudiantes :-
    writeln('--- Lista de estudiantes ---'),
    estudiante(Nombre, Curso),
    format('~w cursa ~w.~n', [Nombre, Curso]),
    fail.    % fuerza el backtracking para mostrar todos
listar_estudiantes :- writeln('-----------------------------').

% ==========================================
% 3️⃣ Agregar un nuevo estudiante
% ==========================================
agregar_estudiante(Nombre, Curso) :-
    assert(estudiante(Nombre, Curso)),
    format('✅ Se ha agregado el estudiante: ~w en el curso ~w.~n', [Nombre, Curso]).

% ==========================================
% 4️⃣ Eliminar un estudiante por nombre
% ==========================================
eliminar_estudiante(Nombre) :-
    retract(estudiante(Nombre, Curso)),
    format('🗑️  Se ha eliminado a ~w del curso ~w.~n', [Nombre, Curso]),
    !.   % evita eliminar múltiples veces
eliminar_estudiante(Nombre) :-
    format('⚠️  No se encontró al estudiante: ~w.~n', [Nombre]).

% ==========================================
% 5️⃣ Eliminar todos los estudiantes
% ==========================================
eliminar_todos :-
    retractall(estudiante(_, _)),
    writeln('🧹 Todos los estudiantes han sido eliminados de la base de conocimiento.').

% ==========================================
% 6️⃣ Actualizar el curso de un estudiante
% ==========================================
actualizar_curso(Nombre, NuevoCurso) :-
    retract(estudiante(Nombre, _)),                % elimina el hecho viejo
    assert(estudiante(Nombre, NuevoCurso)),        % agrega el nuevo
    format('🔁 Se ha actualizado el curso de ~w a ~w.~n', [Nombre, NuevoCurso]),
    !.
actualizar_curso(Nombre, _) :-
    format('⚠️  No se encontró al estudiante ~w para actualizar.~n', [Nombre]).

% ==========================================
% 7️⃣ Agregar solo si no existe (verificación previa)
% ==========================================
agregar_unico(Nombre, Curso) :-
    (   estudiante(Nombre, Curso)
    ->  format('⚠️  El estudiante ~w ya está inscrito en ~w.~n', [Nombre, Curso])
    ;   assert(estudiante(Nombre, Curso)),
        format('✅ Se ha agregado a ~w en el curso ~w.~n', [Nombre, Curso])
    ).

% ==========================================
% 8️⃣ Mostrar un menú interactivo (opcional)
% ==========================================
menu :-
    writeln('========= MENÚ ========='),
    writeln('1. Listar estudiantes'),
    writeln('2. Agregar estudiante'),
    writeln('3. Eliminar estudiante'),
    writeln('4. Actualizar curso'),
    writeln('5. Agregar con verificación'),
    writeln('6. Eliminar todos'),
    writeln('0. Salir'),
    writeln('========================'),
    write('Seleccione una opción: '),
    read(Opcion),
    ejecutar(Opcion).

% ==========================================
% 9️⃣ Lógica del menú
% ==========================================
ejecutar(0) :- writeln('👋 Saliendo del sistema...'), !.

ejecutar(1) :- listar_estudiantes, menu.
ejecutar(2) :-
    write('Nombre: '), read(Nombre),
    write('Curso: '), read(Curso),
    agregar_estudiante(Nombre, Curso),
    menu.
ejecutar(3) :-
    write('Nombre a eliminar: '), read(Nombre),
    eliminar_estudiante(Nombre),
    menu.
ejecutar(4) :-
    write('Nombre: '), read(Nombre),
    write('Nuevo curso: '), read(Nuevo),
    actualizar_curso(Nombre, Nuevo),
    menu.
ejecutar(5) :-
    write('Nombre: '), read(Nombre),
    write('Curso: '), read(Curso),
    agregar_unico(Nombre, Curso),
    menu.
ejecutar(6) :- eliminar_todos, menu.
ejecutar(_) :- writeln('⚠️  Opción no válida.'), menu.

% ==========================================
% 🔹 Inicio del programa
% ==========================================
main :-
    writeln('📘 SISTEMA DE ESTUDIANTES INICIADO'),
    menu.
