# LibroTrueque 📚

Proyecto Final — **ISW-311 Tecnologías de Internet I (Grupo 050)**  
Aplicación web en **ASP.NET Web Forms (C# / .NET Framework 4.8)** y **SQL Server (ADO.NET)** para que padres puedan publicar libros escolares disponibles, registrar los que necesitan y proponer intercambios entre sí.

## Estructura del repositorio

- `LibroTrueque.sln` — Solución de Visual Studio 2022.
- `Script_LibroTrueque.sql` — Script SQL que crea la base de datos `LibroTrueque`, sus 4 tablas (`Usuarios`, `Libros`, `LibrosNecesitados`, `Intercambios`) y datos de prueba.
- `LibroTrueque/` — Proyecto web ASP.NET Web Forms:
  - `Web.config` — Cadena de conexión `LibroTruequeDB` apuntando a `(localdb)\MSSQLLocalDB`.
  - `Datos/ConexionBD.cs` — Conexión ADO.NET con consultas parametrizadas (`SqlParameter`).
  - `Datos/Seguridad.cs` — Encriptación SHA-256 y verificación de sesión.
  - `Site.Master` + `Content/estilos.css` — Plantilla general y diseño responsive para PC y celular.
  - `Default.aspx`, `Registro.aspx`, `Login.aspx`, `Logout.aspx` — Inicio y autenticación.
  - `MisLibros.aspx` — Agregar, ver, editar y eliminar mis libros disponibles.
  - `LibrosNecesitados.aspx` — Agregar, ver y eliminar libros que necesito.
  - `Catalogo.aspx` — Catálogo de libros de otros padres con búsqueda por título o grado.
  - `ProponerIntercambio.aspx` — Elegir uno de mis libros para proponer trueque.
  - `MisIntercambios.aspx` — Ver propuestas recibidas/enviadas, aceptar o rechazar, mostrar teléfono al aceptar y marcar libros como intercambiados.

## Cómo ejecutar el proyecto

1. Abrir **SQL Server Management Studio (SSMS)** o **Visual Studio (SQL Server Object Explorer)** conectado a `(localdb)\MSSQLLocalDB` y ejecutar `Script_LibroTrueque.sql`.
2. Abrir `LibroTrueque.sln` en **Visual Studio 2022**.
3. Presionar **F5** (o **Ctrl + F5**) para iniciar en IIS Express.

## Usuarios de prueba

Todos tienen la contraseña `123456`:
- `maria@correo.com` (María López)
- `carlos@correo.com` (Carlos Pérez)
- `ana@correo.com` (Ana Martínez)
