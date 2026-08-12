-- 1. Creación de la tabla ALUMNO
CREATE TABLE ALUMNOES (
    Matricula VARCHAR(20) NOT NULL,
    Nombre VARCHAR(50) NOT NULL,
    Apellido1 VARCHAR(50) NOT NULL,
    Apellido2 VARCHAR(50) NULL,
    Telefono VARCHAR(15) NULL,
    Correo VARCHAR(100) NULL,
    FechaNacimiento DATE NULL,
    
    -- Clave Primaria
    CONSTRAINT PK_Alumno_Escolar PRIMARY KEY (Matricula)
);
GO

-- 2. Creación de la tabla CREDENCIAL (Relación 1 - 1 con ALUMNO)
CREATE TABLE CREDENCIALOES (
    NumCredencial INT IDENTITY(1,1) NOT NULL,
    FechaExpedicion DATE NOT NULL DEFAULT GETDATE(),
    Vigencia DATE NOT NULL,
    Matricula VARCHAR(20) NOT NULL,
    
    -- Clave Primaria
    CONSTRAINT PK_Credencial_Escolar PRIMARY KEY (NumCredencial),
    
    -- Clave Foránea
    CONSTRAINT FK_Credencial_Alumno_Escolar FOREIGN KEY (Matricula) 
        REFERENCES ALUMNO(Matricula)
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
        
    -- Restricción UNIQUE para asegurar relación 1 a 1
    CONSTRAINT UQ_Credencial_Matricula_Escolar UNIQUE (Matricula)
);
GO

-- 3. Creación de la tabla DEPARTAMENTO
CREATE TABLE DEPARTAMENTOES (
    NumDepto INT IDENTITY(1,1) NOT NULL,
    Nombre VARCHAR(100) NOT NULL,
    Edificio VARCHAR(50) NULL,
    
    -- Clave Primaria
    CONSTRAINT PK_Departamento_Escolar PRIMARY KEY (NumDepto)
);
GO

-- 4. Creación de la tabla PROFESOR (Relación 1 - N con DEPARTAMENTO)
CREATE TABLE PROFESORES (
    NumProf INT IDENTITY(1,1) NOT NULL,
    Nombre VARCHAR(50) NOT NULL,
    Apellido1 VARCHAR(50) NOT NULL,
    Apellido2 VARCHAR(50) NULL,
    NumDepto INT NOT NULL,
    
    -- Clave Primaria
    CONSTRAINT PK_Profesor_Escolar PRIMARY KEY (NumProf),
    
    -- Clave Foránea
    CONSTRAINT FK_Profesor_Departamento_Escolar FOREIGN KEY (NumDepto) 
        REFERENCES DEPARTAMENTO(NumDepto)
        ON DELETE NO ACTION 
        ON UPDATE CASCADE
);
GO

-- 5. Creación de la tabla MATERIA (Relación 1 - N con PROFESOR)
CREATE TABLE MATERIAS(
    ClaveMateria VARCHAR(10) NOT NULL,
    Nombre VARCHAR(100) NOT NULL,
    Creditos INT NOT NULL,
    NumProf INT NOT NULL,
    
    -- Clave Primaria
    CONSTRAINT PK_Materia_Escolar PRIMARY KEY (ClaveMateria),
    
    -- Clave Foránea
    CONSTRAINT FK_Materia_Profesor_Escolar FOREIGN KEY (NumProf) 
        REFERENCES PROFESOR(NumProf)
        ON DELETE NO ACTION 
        ON UPDATE CASCADE
);
GO

-- 6. Creación de la tabla CURSO (Corregida)
CREATE TABLE CURSOS (
    Matricula VARCHAR(20) NOT NULL,
    ClaveMateria VARCHAR(10) NOT NULL,
    CalificacionFinal DECIMAL(4,2) NULL,
    
    -- Clave Primaria Compuesta
    CONSTRAINT PK_Curso_Escolar PRIMARY KEY (Matricula, ClaveMateria),
    
    -- Claves Foráneas
    CONSTRAINT FK_Curso_Alumno_Escolar FOREIGN KEY (Matricula) 
        REFERENCES ALUMNO(Matricula)
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
        
    CONSTRAINT FK_Curso_Materia_Escolar FOREIGN KEY (ClaveMateria) 
        REFERENCES MATERIA(ClaveMateria)
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);
GO

-- 7. Creación de la tabla PROYECTO (Relación 1 - N con DEPARTAMENTO)
CREATE TABLE PROYECTO (
    NumProyecto INT IDENTITY(1,1) NOT NULL,
    Nombre VARCHAR(100) NOT NULL,
    Presupuesto DECIMAL(12,2) NULL,
    NumDepto INT NOT NULL,
    
    -- Clave Primaria
    CONSTRAINT PK_Proyecto_Escolar PRIMARY KEY (NumProyecto),
    
    -- Clave Foránea
    CONSTRAINT FK_Proyecto_Departamento_Escolar FOREIGN KEY (NumDepto) 
        REFERENCES DEPARTAMENTO(NumDepto)
        ON DELETE NO ACTION 
        ON UPDATE CASCADE
);
GO

-- 8. Creación de la tabla DEPENDIENTE (Entidad débil asociada a PROFESOR)
CREATE TABLE DEPENDIENTE (
    NumProf INT NOT NULL,
    NombreDep VARCHAR(50) NOT NULL,
    Parentesco VARCHAR(30) NULL,
    FechaNacimiento DATE NULL,
    
    -- Clave Primaria Compuesta
    CONSTRAINT PK_Dependiente_Escolar PRIMARY KEY (NumProf, NombreDep),
    
    -- Clave Foránea
    CONSTRAINT FK_Dependiente_Profesor_Escolar FOREIGN KEY (NumProf) 
        REFERENCES PROFESOR(NumProf)
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);
GO

-- 9. Creación de la tabla PARTICIPA (Relación N - M entre PROFESOR y PROYECTO)
CREATE TABLE PARTICIPA (
    NumProf INT NOT NULL,
    NumProyecto INT NOT NULL,
    FechaInicio DATE NOT NULL DEFAULT GETDATE(),
    Rol VARCHAR(50) NULL,
    
    -- Clave Primaria Compuesta
    CONSTRAINT PK_Participa_Escolar PRIMARY KEY (NumProf, NumProyecto),
    
    -- Claves Foráneas
    CONSTRAINT FK_Participa_Profesor_Escolar FOREIGN KEY (NumProf) 
        REFERENCES PROFESOR(NumProf)
        ON DELETE NO ACTION 
        ON UPDATE NO ACTION,
        
    CONSTRAINT FK_Participa_Proyecto_Escolar FOREIGN KEY (NumProyecto) 
        REFERENCES PROYECTO(NumProyecto)
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);
GO