# +decimas

<img src="icono-masdecimas.png" width="96" alt="Ícono de +decimas">

App para registrar las décimas que ganan mis estudiantes por tareas pedagógicas, ferias y muestras externas de su especialidad, y para que cada estudiante vea cuántas décimas tiene y a qué asignatura corresponden.

## Funciones

**Docente**
- Registrar décimas: curso, estudiante, asignatura (con color propio), cantidad, fecha, motivo y detalle.
- Resumen con totales por estudiante y asignatura, filtros por curso y asignatura, y búsqueda por nombre.
- Editar y eliminar registros.
- Copiar el resumen para pegarlo en Excel.
- Cargar la lista de estudiantes de un curso (un nombre por línea).

**Estudiantes**
- Elegir curso y nombre para ver sus décimas por asignatura, el total y el historial con el motivo de cada una.

## Cursos y asignaturas

| Curso | Asignaturas |
|---|---|
| 3° Programación | Programación y base de datos · Sistemas operativos · Taller de Excel · Instalación de equipos |
| 4° Programación | Desarrollo de aplicaciones web · Programación orientada a objetos · Análisis experiencia empresas |
| 3° Administración | Utilización de información contable |
| 3° OP | Taller de Excel |

Para cambiar cursos, asignaturas o colores, edita las constantes `CURSOS` y `COLOR` al inicio del `<script>` en `index.html`.

## Cómo funciona

Es una sola página (`index.html`) que corre como artifact de Claude. Los datos se guardan en la base de datos del artifact (`claude.use("db")`):

- `decimas`: un documento por registro (`curso`, `estudiante`, `asignatura`, `cantidad`, `motivo`, `detalle`, `fecha`, `creado`).
- `alumnos`: lista de estudiantes por curso (`curso`, `nombre`).

Reglas de acceso: todos los que abren la página pueden leer y solo la dueña o el dueño (y los editores) pueden escribir. Las pestañas Registrar y Resumen solo aparecen para la dueña o el dueño.

> Si abres `index.html` fuera de Claude (por ejemplo, con GitHub Pages), la página carga pero no se conecta a la base de datos y muestra un aviso para iniciar sesión.
