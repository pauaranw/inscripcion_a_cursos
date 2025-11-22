CREATE DATABASE inscripcionacursos;

use inscripcionacursos;

-- Crear el siguiente modelo ERD para una base de datos de inscripciones a cursos
create table estudiantes (
	id_estudiante int auto_increment not null  primary key,
    nombre varchar(30) not null,
    edad int not null
);

create table cursos (
	id_curso int auto_increment not null primary key,
    nombre varchar(30) not null,
    duracion int    
);

create table inscripciones (
	id_estudiante int,
    id_curso int,
    primary key (id_estudiante, id_curso),
    foreign key (id_estudiante) references estudiantes(id_estudiante),
    foreign key (id_curso) references cursos (id_curso)
);

-- Inserta al menos cinco nuevos estudiantes en la tabla «estudiantes».
insert into estudiantes (nombre, edad) values
('Andrea Pérez', 21), -- ID 1
('Carlos Gómez', 24), -- ID 2
('Laura Fuentes', 19), -- ID 3
('Roberto Núñez', 28), -- ID 4
('Sofía Torres', 22);  -- ID 5

-- Inserta al menos cuatro nuevos cursos en la tabla «cursos».
insert into cursos (nombre, duracion) values
('Programación Avanzada', '80'),  -- ID 1
('Bases de Datos SQL', '60'),    -- ID 2
('Diseño UX/UI', '40'),          -- ID 3
('Marketing Digital', '50');     -- ID 4

-- Asociar a cuatro de los estudiantes a al menos dos de los cursos dados de alta.
insert into inscripciones (id_estudiante, id_curso) values
(1, 1), -- Andrea: Programación
(1, 2), -- Andrea: SQL
(2, 2), -- Carlos: SQL
(2, 3), -- Carlos: UX/UI
(3, 1), -- Laura: Programación
(3, 4), -- Laura: Marketing
(4, 3), -- Roberto: UX/UI
(4, 4); -- Roberto: Marketing

-- Proyecta a todos los estudiantes y sus respectivos cursos.
select estudiantes.nombre as estudiante, cursos.nombre as cursos 
from estudiantes left join inscripciones 
on estudiantes.id_estudiante = inscripciones.id_estudiante
left join cursos 
on inscripciones.id_curso = cursos.id_curso;

-- Proyecta todos los estudiantes que están inscritos en un 
-- curso específico, utilizando el nombre del curso como criterio de búsqueda
select estudiantes.nombre as estudiante, cursos.nombre as cursos 
from inscripciones 
inner join estudiantes on  inscripciones.id_estudiante = estudiantes.id_estudiante
inner join cursos on inscripciones.id_curso = cursos.id_curso
WHERE cursos.nombre = 'Bases de Datos SQL';

-- Proyecta todos los cursos en los que está inscrito un estudiante específico, 
-- utilizando su nombre como criterio de búsqueda.
select estudiantes.nombre as estudiante, cursos.nombre as cursos 
from inscripciones 
inner join estudiantes on  inscripciones.id_estudiante = estudiantes.id_estudiante
inner join cursos on inscripciones.id_curso = cursos.id_curso
WHERE estudiantes.nombre = 'Roberto Núñez';

-- Cuenta el número de estudiantes inscritos en cada curso y 
-- muestra el nombre del curso junto con el número de estudiantes inscritos.
select cursos.nombre AS curso, count(inscripciones.id_estudiante) as total_estudiantes
from cursos left join inscripciones
on cursos.id_curso = inscripciones.id_curso
group by cursos.id_curso, cursos.nombre;

-- Encuentra los estudiantes que no están inscritos en ningún curso
select estudiantes.id_estudiante, estudiantes.nombre
from estudiantes left join inscripciones 
on estudiantes.id_estudiante = inscripciones.id_estudiante
where inscripciones.id_curso is null;