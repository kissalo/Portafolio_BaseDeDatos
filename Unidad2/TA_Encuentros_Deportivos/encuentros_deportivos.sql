-- =====================================================
-- Script DDL - Base de datos Congresillo
-- =====================================================

CREATE DATABASE IF NOT EXISTS db_competencias_deportivas_condoy;
USE db_competencias_deportivas_condoy;

-- -----------------------------------------------------
-- Facultad
-- -----------------------------------------------------
CREATE TABLE Facultad (
    id_facultad INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(70) NOT NULL,
    siglas VARCHAR(10) NOT NULL
);

-- -----------------------------------------------------
-- Carrera
-- -----------------------------------------------------
CREATE TABLE Carrera (
    id_carrera INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(70) NOT NULL,
    id_facultad INT NOT NULL,
    CONSTRAINT fk_carrera_facultad
        FOREIGN KEY (id_facultad) REFERENCES Facultad (id_facultad)
);

-- -----------------------------------------------------
-- Competencia
-- -----------------------------------------------------
CREATE TABLE Competencia (
    id_competencia VARCHAR(5) PRIMARY KEY,
    nombre VARCHAR(10),
    fecha_inicio TIMESTAMP NOT NULL,
    fecha_fin TIMESTAMP NOT NULL,
    fecha_inicio_inscripcion TIMESTAMP NOT NULL,
    fecha_fin_inscripcion TIMESTAMP NOT NULL
);

-- -----------------------------------------------------
-- Congresillo
-- -----------------------------------------------------
CREATE TABLE Congresillo (
    id_congresillo INT PRIMARY KEY AUTO_INCREMENT,
    lugar VARCHAR(75) NOT NULL,
    fecha DATE NOT NULL,
    id_competencia VARCHAR(5) NOT NULL,
    CONSTRAINT fk_congresillo_competencia
        FOREIGN KEY (id_competencia) REFERENCES Competencia (id_competencia)
);

-- -----------------------------------------------------
-- Jugador
-- -----------------------------------------------------
CREATE TABLE Jugador (
    id_jugador INT PRIMARY KEY AUTO_INCREMENT,
    cedula VARCHAR(10) UNIQUE NOT NULL,
    nombres VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    genero VARCHAR(10) NOT NULL,
    correo_institucional VARCHAR(75) UNIQUE NOT NULL,
    fecha_nacimiento DATE,
    id_carrera INT NOT NULL,
    CONSTRAINT fk_jugador_carrera
        FOREIGN KEY (id_carrera) REFERENCES Carrera (id_carrera)
);

-- -----------------------------------------------------
-- Inscripcion_Carrera
-- -----------------------------------------------------
CREATE TABLE Inscripcion_Carrera (
    id_inscripcion INT PRIMARY KEY AUTO_INCREMENT,
    fecha_registro DATE,
    id_carrera INT NOT NULL,
    id_competencia VARCHAR(5) NOT NULL,
    id_jugador_delegado INT NOT NULL,
    CONSTRAINT fk_inscripcion_carrera
        FOREIGN KEY (id_carrera) REFERENCES Carrera (id_carrera),
    CONSTRAINT fk_inscripcion_competencia
        FOREIGN KEY (id_competencia) REFERENCES Competencia (id_competencia),
    CONSTRAINT fk_inscripcion_jugador_delegado
        FOREIGN KEY (id_jugador_delegado) REFERENCES Jugador (id_jugador)
);

-- -----------------------------------------------------
-- Nomina_jugador
-- -----------------------------------------------------
CREATE TABLE Nomina_jugador (
    id_nomina INT PRIMARY KEY AUTO_INCREMENT,
    id_jugador INT NOT NULL,
    id_inscripcion_carrera INT NOT NULL,
    CONSTRAINT fk_nomina_jugador
        FOREIGN KEY (id_jugador) REFERENCES Jugador (id_jugador),
    CONSTRAINT fk_nomina_inscripcion
        FOREIGN KEY (id_inscripcion_carrera) REFERENCES Inscripcion_Carrera (id_inscripcion)
);

-- -----------------------------------------------------
-- Disciplina
-- -----------------------------------------------------
CREATE TABLE Disciplina (
    id_disciplina INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(75) NOT NULL,
    modalidad VARCHAR(75) NOT NULL,
    isGrupal BOOLEAN NOT NULL
);

-- -----------------------------------------------------
-- Presupuesto
-- -----------------------------------------------------
CREATE TABLE Presupuesto (
    id_presupuesto INT PRIMARY KEY AUTO_INCREMENT,
    valor_total DOUBLE NOT NULL,
    id_disciplina INT NOT NULL,
    CONSTRAINT fk_presupuesto_disciplina
        FOREIGN KEY (id_disciplina) REFERENCES Disciplina (id_disciplina)
);

-- -----------------------------------------------------
-- Presupuesto_detalle
-- -----------------------------------------------------
CREATE TABLE Presupuesto_detalle (
    id_presupuesto_detalle INT PRIMARY KEY AUTO_INCREMENT,
    concepto VARCHAR(75) NOT NULL,
    cantidad INT NOT NULL,
    valor_unitario DOUBLE NOT NULL,
    id_presupuesto_disciplina INT NOT NULL,
    CONSTRAINT fk_presupuesto_detalle_presupuesto
        FOREIGN KEY (id_presupuesto_disciplina) REFERENCES Presupuesto (id_presupuesto)
);

-- -----------------------------------------------------
-- Categoria
-- -----------------------------------------------------
CREATE TABLE Categoria (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(75) NOT NULL
);

-- -----------------------------------------------------
-- Disciplina_categoria
-- -----------------------------------------------------
CREATE TABLE Disciplina_categoria (
    id_disciplina_categoria INT PRIMARY KEY AUTO_INCREMENT,
    id_disciplina INT NOT NULL,
    id_categoria INT NOT NULL,
    CONSTRAINT fk_disc_cat_disciplina
        FOREIGN KEY (id_disciplina) REFERENCES Disciplina (id_disciplina),
    CONSTRAINT fk_disc_cat_categoria
        FOREIGN KEY (id_categoria) REFERENCES Categoria (id_categoria)
);

-- -----------------------------------------------------
-- Jugador_categoria
-- -----------------------------------------------------
CREATE TABLE Jugador_categoria (
    id_jugador_categoria INT PRIMARY KEY AUTO_INCREMENT,
    id_nomina_jugador INT NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    CONSTRAINT fk_jug_cat_nomina
        FOREIGN KEY (id_nomina_jugador) REFERENCES Nomina_jugador (id_nomina),
    CONSTRAINT fk_jug_cat_disc_cat
        FOREIGN KEY (id_disciplina_categoria) REFERENCES Disciplina_categoria (id_disciplina_categoria)
);

-- -----------------------------------------------------
-- Fase
-- -----------------------------------------------------
CREATE TABLE Fase (
    id_fase INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(75) NOT NULL,
    tipo VARCHAR(40) NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    CONSTRAINT fk_fase_disc_cat
        FOREIGN KEY (id_disciplina_categoria) REFERENCES Disciplina_categoria (id_disciplina_categoria)
);

-- -----------------------------------------------------
-- Ronda
-- -----------------------------------------------------
CREATE TABLE Ronda (
    id_ronda INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(40) NOT NULL,
    id_fase INT NOT NULL,
    numero INT,
    CONSTRAINT fk_ronda_fase
        FOREIGN KEY (id_fase) REFERENCES Fase (id_fase)
);

-- -----------------------------------------------------
-- Grupo
-- -----------------------------------------------------
CREATE TABLE Grupo (
    id_grupo INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(75),
    id_disciplina_categoria INT NOT NULL,
    CONSTRAINT fk_grupo_disc_cat
        FOREIGN KEY (id_disciplina_categoria) REFERENCES Disciplina_categoria (id_disciplina_categoria)
);

-- -----------------------------------------------------
-- Equipo
-- -----------------------------------------------------
CREATE TABLE Equipo (
    id_equipo INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(75) NOT NULL,
    numIntegrantes INT NOT NULL,
    id_grupo INT NOT NULL,
    puesto_en_grupo INT,
    CONSTRAINT fk_equipo_grupo
        FOREIGN KEY (id_grupo) REFERENCES Grupo (id_grupo)
);

-- -----------------------------------------------------
-- Equipo_jugador
-- -----------------------------------------------------
CREATE TABLE Equipo_jugador (
    id_equipo_jugador INT PRIMARY KEY AUTO_INCREMENT,
    id_equipo INT NOT NULL,
    id_jugador_categoria INT NOT NULL,
    CONSTRAINT fk_equipo_jugador_equipo
        FOREIGN KEY (id_equipo) REFERENCES Equipo (id_equipo),
    CONSTRAINT fk_equipo_jugador_jug_cat
        FOREIGN KEY (id_jugador_categoria) REFERENCES Jugador_categoria (id_jugador_categoria)
);

-- -----------------------------------------------------
-- Encuentro_Deportivo
-- -----------------------------------------------------
CREATE TABLE Encuentro_Deportivo (
    id_encuentro_deportivo INT PRIMARY KEY AUTO_INCREMENT,
    duracion INT,
    fecha DATE NOT NULL,
    lugar VARCHAR(75),
    id_disciplina_categoria INT NOT NULL,
    tipo VARCHAR(75),
    hora TIMESTAMP NOT NULL,
    id_ronda INT,
    CONSTRAINT fk_encuentro_disc_cat
        FOREIGN KEY (id_disciplina_categoria) REFERENCES Disciplina_categoria (id_disciplina_categoria),
    CONSTRAINT fk_encuentro_ronda
        FOREIGN KEY (id_ronda) REFERENCES Ronda (id_ronda)
);

-- -----------------------------------------------------
-- Equipo_Encuentro_Deportivo
-- -----------------------------------------------------
CREATE TABLE Equipo_Encuentro_Deportivo (
    id_equipo_ed INT PRIMARY KEY AUTO_INCREMENT,
    id_equipo INT NOT NULL,
    id_partido INT NOT NULL,
    CONSTRAINT fk_eed_equipo
        FOREIGN KEY (id_equipo) REFERENCES Equipo (id_equipo),
    CONSTRAINT fk_eed_encuentro
        FOREIGN KEY (id_partido) REFERENCES Encuentro_Deportivo (id_encuentro_deportivo)
);

-- -----------------------------------------------------
-- Arbitro
-- -----------------------------------------------------
CREATE TABLE Arbitro (
    id_arbitro INT PRIMARY KEY AUTO_INCREMENT,
    cedula VARCHAR(10) UNIQUE NOT NULL,
    nombres VARCHAR(75) NOT NULL,
    apellidos VARCHAR(75) NOT NULL,
    genero ENUM('FEM', 'MASC') NOT NULL,
    licencia VARCHAR(10)
);

-- -----------------------------------------------------
-- Arbitro_Encuentro_Deportivo
-- -----------------------------------------------------
CREATE TABLE Arbitro_Encuentro_Deportivo (
    id_arbitro_encuentro_deportivo INT PRIMARY KEY AUTO_INCREMENT,
    id_arbitro INT NOT NULL,
    id_encuentro_deportivo INT NOT NULL,
    CONSTRAINT fk_aed_arbitro
        FOREIGN KEY (id_arbitro) REFERENCES Arbitro (id_arbitro),
    CONSTRAINT fk_aed_encuentro
        FOREIGN KEY (id_encuentro_deportivo) REFERENCES Encuentro_Deportivo (id_encuentro_deportivo)
);

-- -----------------------------------------------------
-- Resultado
-- -----------------------------------------------------
CREATE TABLE Resultado (
    id_resultado INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATE,
    posicion INT NOT NULL,
    descripcion TEXT,
    id_equipo INT NOT NULL,
    id_ronda INT NOT NULL,
    CONSTRAINT fk_resultado_equipo
        FOREIGN KEY (id_equipo) REFERENCES Equipo (id_equipo),
    CONSTRAINT fk_resultado_ronda
        FOREIGN KEY (id_ronda) REFERENCES Ronda (id_ronda)
);

-- ------------------------------------------------------
-- Premiacion
-- ------------------------------------------------------
CREATE TABLE Premiacion (
    id_premiacion INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATE,
    descripcion_premio TEXT,
    puesto_premiado INT NOT NULL,
    id_equipo INT NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    CONSTRAINT fk_equipo
        FOREIGN KEY (id_equipo) REFERENCES Equipo (id_equipo),
    CONSTRAINT fk_disciplina_categoria
        FOREIGN KEY (id_disciplina_categoria) REFERENCES Disciplina_Categoria (id_disciplina_categoria)
);