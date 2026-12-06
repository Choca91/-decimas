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

## Instalación en Vercel con Supabase

1. **Crea un proyecto en [Supabase](https://supabase.com)** (plan gratis).
2. **Crea las tablas:** en *SQL Editor → New query*, pega el contenido de `supabase/schema.sql` y presiona *Run*.
3. **Crea tu usuario docente:** en *Authentication → Users → Add user → Create new user*, escribe tu correo y una contraseña y marca *Auto Confirm User*.
4. **Cierra los registros nuevos:** en *Authentication → Sign In / Providers*, desactiva *Allow new users to sign up*. Así nadie más puede crear una cuenta y escribir décimas.
5. **Conecta la app:** en *Project Settings → API* copia la *Project URL* y la *anon public key* y pégalas en `config.js`. Haz commit; Vercel vuelve a publicar solo.
6. Abre tu página de Vercel, toca **Ingreso docente** al final y entra con tu correo y contraseña. Aparecen las pestañas Registrar y Resumen.

Los estudiantes solo abren el link: no necesitan cuenta ni pueden modificar nada.

## Cómo funciona

`index.html` es toda la app. Se conecta a la base de datos de dos formas:

- **Supabase** (Vercel u otro hosting): si `config.js` tiene la URL y la clave. Las reglas de `supabase/schema.sql` permiten leer a todos y escribir solo con sesión iniciada.
- **Artifact de Claude**: si `config.js` está vacío y la página corre dentro de Claude, usa la base de datos del artifact.

Tablas:

- `decimas`: un registro por entrega de décimas (`curso`, `estudiante`, `asignatura`, `cantidad`, `motivo`, `detalle`, `fecha`, `creado`).
- `alumnos`: lista de estudiantes por curso (`curso`, `nombre`).

> Privacidad: cualquier persona con el link puede ver las décimas de cualquier estudiante, eligiendo su curso y nombre.
