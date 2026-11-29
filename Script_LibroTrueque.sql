-- ============================================================
-- Script de Base de Datos - Proyecto Final: LibroTrueque
-- Asignatura: ISW-311 Tecnologías de Internet I
-- ============================================================

IF DB_ID('LibroTrueque') IS NULL
BEGIN
    CREATE DATABASE LibroTrueque;
END
GO

USE LibroTrueque;
GO

-- Eliminar tablas si existen (en orden inverso por llaves foráneas)
IF OBJECT_ID('dbo.Intercambios', 'U') IS NOT NULL DROP TABLE dbo.Intercambios;
IF OBJECT_ID('dbo.LibrosNecesitados', 'U') IS NOT NULL DROP TABLE dbo.LibrosNecesitados;
IF OBJECT_ID('dbo.Libros', 'U') IS NOT NULL DROP TABLE dbo.Libros;
IF OBJECT_ID('dbo.Usuarios', 'U') IS NOT NULL DROP TABLE dbo.Usuarios;
GO

-- 1. Tabla Usuarios
CREATE TABLE dbo.Usuarios (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(120) NOT NULL UNIQUE,
    Telefono NVARCHAR(25) NOT NULL,
    Contrasena NVARCHAR(255) NOT NULL
);
GO

-- 2. Tabla Libros (disponibles u ofrecidos por cada padre)
CREATE TABLE dbo.Libros (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UsuarioId INT NOT NULL,
    Titulo NVARCHAR(150) NOT NULL,
    Materia NVARCHAR(100) NOT NULL,
    Grado NVARCHAR(60) NOT NULL,
    Editorial NVARCHAR(100) NOT NULL,
    EstadoFisico NVARCHAR(20) NOT NULL CHECK (EstadoFisico IN ('Nuevo', 'Bueno', 'Usado')),
    Disponible BIT NOT NULL DEFAULT 1,
    CONSTRAINT FK_Libros_Usuarios FOREIGN KEY (UsuarioId) REFERENCES dbo.Usuarios(Id)
);
GO

-- 3. Tabla LibrosNecesitados (libros que busca cada padre)
CREATE TABLE dbo.LibrosNecesitados (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UsuarioId INT NOT NULL,
    Titulo NVARCHAR(150) NOT NULL,
    Materia NVARCHAR(100) NOT NULL,
    Grado NVARCHAR(60) NOT NULL,
    CONSTRAINT FK_LibrosNecesitados_Usuarios FOREIGN KEY (UsuarioId) REFERENCES dbo.Usuarios(Id)
);
GO

-- 4. Tabla Intercambios
CREATE TABLE dbo.Intercambios (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    LibroSolicitadoId INT NOT NULL,
    LibroOfrecidoId INT NOT NULL,
    SolicitanteId INT NOT NULL,
    Estado NVARCHAR(20) NOT NULL DEFAULT 'Pendiente' CHECK (Estado IN ('Pendiente', 'Aceptado', 'Rechazado')),
    Fecha DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Intercambios_LibroSolicitado FOREIGN KEY (LibroSolicitadoId) REFERENCES dbo.Libros(Id),
    CONSTRAINT FK_Intercambios_LibroOfrecido FOREIGN KEY (LibroOfrecidoId) REFERENCES dbo.Libros(Id),
    CONSTRAINT FK_Intercambios_Solicitante FOREIGN KEY (SolicitanteId) REFERENCES dbo.Usuarios(Id)
);
GO

-- ============================================================
-- DATOS DE PRUEBA
-- Nota: La contraseña de los usuarios de prueba es: 123456
-- (almacenada en SHA-256)
-- ============================================================

INSERT INTO dbo.Usuarios (Nombre, Correo, Telefono, Contrasena) VALUES
(N'María López',     N'maria@correo.com',  N'809-555-0101', N'8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'),
(N'Carlos Pérez',    N'carlos@correo.com', N'809-555-0202', N'8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'),
(N'Ana Martínez',    N'ana@correo.com',    N'829-555-0303', N'8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92');
GO

-- Libros de María (UsuarioId = 1)
INSERT INTO dbo.Libros (UsuarioId, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible) VALUES
(1, N'Matemática Activa 5to',       N'Matemáticas',       N'5to Primaria',   N'Santillana', N'Bueno', 1),
(1, N'Lengua Española 4to',         N'Lengua Española',   N'4to Primaria',   N'SM',         N'Nuevo', 1),
(1, N'Ciencias Naturales 3ro',      N'Ciencias Naturales',N'3ro Primaria',   N'Actualidad', N'Usado', 0);

-- Libros de Carlos (UsuarioId = 2)
INSERT INTO dbo.Libros (UsuarioId, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible) VALUES
(2, N'Matemática 6to Primaria',     N'Matemáticas',       N'6to Primaria',   N'Santillana', N'Bueno', 1),
(2, N'Historia Dominicana 1ro Sec.',N'Ciencias Sociales', N'1ro Secundaria', N'Susana',     N'Bueno', 1),
(2, N'English Explorer 4',          N'Inglés',            N'4to Primaria',   N'Oxford',     N'Nuevo', 0);

-- Libros de Ana (UsuarioId = 3)
INSERT INTO dbo.Libros (UsuarioId, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible) VALUES
(3, N'Física Básica 3ro Sec.',      N'Física',            N'3ro Secundaria', N'Santillana', N'Bueno', 1),
(3, N'Biología y Vida 2do Sec.',    N'Biología',          N'2do Secundaria', N'SM',         N'Usado', 1);
GO

-- Libros que necesitan los padres
INSERT INTO dbo.LibrosNecesitados (UsuarioId, Titulo, Materia, Grado) VALUES
(1, N'Matemática 6to Primaria',      N'Matemáticas',       N'6to Primaria'),
(1, N'Historia Dominicana 1ro Sec.', N'Ciencias Sociales', N'1ro Secundaria'),
(2, N'Matemática Activa 5to',        N'Matemáticas',       N'5to Primaria'),
(3, N'Lengua Española 4to',          N'Lengua Española',   N'4to Primaria');
GO

-- Intercambios de prueba:
-- 1) Carlos (Id=2) propone a María (Id=1) darle Matemática 6to (Id=4) por Matemática Activa 5to (Id=1) -> Pendiente
-- 2) María (Id=1) y Carlos (Id=2) ya aceptaron un intercambio previo entre Ciencias Naturales 3ro (Id=3) y English Explorer 4 (Id=6) -> Aceptado
INSERT INTO dbo.Intercambios (LibroSolicitadoId, LibroOfrecidoId, SolicitanteId, Estado, Fecha) VALUES
(1, 4, 2, N'Pendiente', DATEADD(HOUR, -5, GETDATE())),
(6, 3, 1, N'Aceptado',  DATEADD(DAY, -1, GETDATE()));
GO
