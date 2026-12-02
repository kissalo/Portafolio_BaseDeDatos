-- =====================================================
-- Script DML (INSERTs) - Base de datos Congresillo
-- Basado en: Juegos Deportivos Estudiantiles Intercarreras UNL 2026
-- Ejecutar DESPUES de congresillo.sql (el orden respeta las FK)
-- Datos de personas ficticios (cedulas y correos inventados)
-- =====================================================

USE congresillo;

-- -----------------------------------------------------
-- Facultad (5 facultades principales de la UNL)
-- -----------------------------------------------------
INSERT INTO Facultad (id_facultad, nombre, siglas) VALUES
(1, 'Facultad Agropecuaria y de Recursos Naturales Renovables', 'FARNR'),
(2, 'Facultad de la Educacion, el Arte y la Comunicacion', 'FEAC'),
(3, 'Facultad Juridica, Social y Administrativa', 'FJSA'),
(4, 'Facultad de la Salud Humana', 'FSH'),
(5, 'Facultad de la Energia, Industrias y Recursos Naturales No Renovables', 'FEIRNNR');

-- -----------------------------------------------------
-- Carrera (5 por facultad)
-- -----------------------------------------------------
INSERT INTO Carrera (id_carrera, nombre, id_facultad) VALUES
(1, 'Agronomia', 1),
(2, 'Ingenieria Agricola', 1),
(3, 'Ingenieria Ambiental', 1),
(4, 'Ingenieria Forestal', 1),
(5, 'Medicina Veterinaria', 1),
(6, 'Artes Musicales', 2),
(7, 'Artes Visuales', 2),
(8, 'Comunicacion', 2),
(9, 'Pedagogia de la Actividad Fisica y Deporte', 2),
(10, 'Educacion Basica', 2),
(11, 'Administracion de Empresas', 3),
(12, 'Derecho', 3),
(13, 'Economia', 3),
(14, 'Contabilidad y Auditoria', 3),
(15, 'Trabajo Social', 3),
(16, 'Medicina', 4),
(17, 'Enfermeria', 4),
(18, 'Odontologia', 4),
(19, 'Laboratorio Clinico', 4),
(20, 'Psicologia Clinica', 4),
(21, 'Ingenieria en Computacion', 5),
(22, 'Ingenieria en Electricidad', 5),
(23, 'Ingenieria Electromecanica', 5),
(24, 'Ingenieria Civil', 5),
(25, 'Arquitectura Sostenible', 5);

-- -----------------------------------------------------
-- Competencia
-- -----------------------------------------------------
INSERT INTO Competencia
(id_competencia, nombre, fecha_inicio, fecha_fin, fecha_inicio_inscripcion, fecha_fin_inscripcion) VALUES
('IC26', 'INTERC2026', '2026-11-06 08:00:00', '2026-11-17 20:00:00',
 '2026-10-12 20:00:00', '2026-10-30 18:00:00');

-- -----------------------------------------------------
-- Congresillo (socializacion y tecnico)
-- -----------------------------------------------------
INSERT INTO Congresillo (id_congresillo, lugar, fecha, id_competencia) VALUES
(1, 'Salon social de Bienestar Estudiantil', '2026-10-12', 'IC26'),
(2, 'Salon social de Bienestar Estudiantil', '2026-11-04', 'IC26');

-- -----------------------------------------------------
-- Jugador (56 jugadores de 11 carreras)
--  1-20  Futbol 9 varones   (Computacion, Medicina, Derecho, Agronomia)
--  21-40 Baloncesto damas   (Enfermeria, PAFD, Economia, Ambiental)
--  41-56 Relevos 4x100 var. (PAFD, Civil, Odontologia, Admin. Empresas)
-- -----------------------------------------------------
INSERT INTO Jugador
(id_jugador, cedula, nombres, apellidos, genero, correo_institucional, fecha_nacimiento, id_carrera) VALUES
(1, '1104500001', 'Carlos Andres', 'Ortega Jaramillo', 'Masculino', 'carlos.ortega@unl.edu.ec', '2003-04-12', 21),
(2, '1104500002', 'Luis Miguel', 'Cueva Armijos', 'Masculino', 'luis.cueva@unl.edu.ec', '2002-09-23', 21),
(3, '1104500003', 'Kevin Santiago', 'Ludena Torres', 'Masculino', 'kevin.ludena@unl.edu.ec', '2004-01-15', 21),
(4, '1104500004', 'Diego Fernando', 'Ojeda Rios', 'Masculino', 'diego.ojeda@unl.edu.ec', '2003-11-02', 21),
(5, '1104500005', 'Bryan Alexander', 'Gonzaga Pardo', 'Masculino', 'bryan.gonzaga@unl.edu.ec', '2005-06-30', 21),
(6, '1104500006', 'Jose Daniel', 'Zhunaula Leon', 'Masculino', 'jose.zhunaula@unl.edu.ec', '2002-03-18', 16),
(7, '1104500007', 'Andres Mateo', 'Cabrera Ayala', 'Masculino', 'andres.cabrera@unl.edu.ec', '2003-07-07', 16),
(8, '1104500008', 'Marco Antonio', 'Soto Valarezo', 'Masculino', 'marco.soto@unl.edu.ec', '2004-12-21', 16),
(9, '1104500009', 'Esteban Paul', 'Jimenez Castillo', 'Masculino', 'esteban.jimenez@unl.edu.ec', '2003-05-09', 16),
(10, '1104500010', 'Fernando Javier', 'Salinas Rojas', 'Masculino', 'fernando.salinas@unl.edu.ec', '2002-10-27', 16),
(11, '1104500011', 'Pablo Sebastian', 'Mora Cevallos', 'Masculino', 'pablo.mora@unl.edu.ec', '2004-02-14', 12),
(12, '1104500012', 'Juan Pablo', 'Aguirre Espinosa', 'Masculino', 'juan.aguirre@unl.edu.ec', '2003-08-05', 12),
(13, '1104500013', 'Santiago David', 'Reyes Montero', 'Masculino', 'santiago.reyes@unl.edu.ec', '2005-01-19', 12),
(14, '1104500014', 'Cristian Ivan', 'Paladines Vega', 'Masculino', 'cristian.paladines@unl.edu.ec', '2002-12-01', 12),
(15, '1104500015', 'Mauricio Xavier', 'Granda Luna', 'Masculino', 'mauricio.granda@unl.edu.ec', '2004-09-16', 12),
(16, '1104500016', 'Wilson Eduardo', 'Quezada Mendoza', 'Masculino', 'wilson.quezada@unl.edu.ec', '2003-03-25', 1),
(17, '1104500017', 'Byron Patricio', 'Lapo Merino', 'Masculino', 'byron.lapo@unl.edu.ec', '2004-06-11', 1),
(18, '1104500018', 'Henry Alexis', 'Cango Sarango', 'Masculino', 'henry.cango@unl.edu.ec', '2002-11-08', 1),
(19, '1104500019', 'Danilo Rafael', 'Tinoco Poma', 'Masculino', 'danilo.tinoco@unl.edu.ec', '2005-04-03', 1),
(20, '1104500020', 'Oscar Ruben', 'Vivanco Ochoa', 'Masculino', 'oscar.vivanco@unl.edu.ec', '2003-10-29', 1),
(21, '1104500021', 'Maria Fernanda', 'Rodriguez Pineda', 'Femenino', 'maria.rodriguez@unl.edu.ec', '2003-02-13', 17),
(22, '1104500022', 'Gabriela Alexandra', 'Sanchez Burneo', 'Femenino', 'gabriela.sanchez@unl.edu.ec', '2004-05-26', 17),
(23, '1104500023', 'Daniela Estefania', 'Valdivieso Cruz', 'Femenino', 'daniela.valdivieso@unl.edu.ec', '2002-08-17', 17),
(24, '1104500024', 'Andrea Lisbeth', 'Correa Guaman', 'Femenino', 'andrea.correa@unl.edu.ec', '2005-03-09', 17),
(25, '1104500025', 'Karla Nicole', 'Benitez Loaiza', 'Femenino', 'karla.benitez@unl.edu.ec', '2004-11-30', 17),
(26, '1104500026', 'Paola Alejandra', 'Guerrero Idrovo', 'Femenino', 'paola.guerrero@unl.edu.ec', '2003-07-21', 9),
(27, '1104500027', 'Valeria Monserrath', 'Herrera Lozano', 'Femenino', 'valeria.herrera@unl.edu.ec', '2004-01-04', 9),
(28, '1104500028', 'Sofia Carolina', 'Medina Quizhpe', 'Femenino', 'sofia.medina@unl.edu.ec', '2002-06-15', 9),
(29, '1104500029', 'Lucia Belen', 'Carrion Arevalo', 'Femenino', 'lucia.carrion@unl.edu.ec', '2005-09-12', 9),
(30, '1104500030', 'Jessica Paulina', 'Pacheco Samaniego', 'Femenino', 'jessica.pacheco@unl.edu.ec', '2003-12-24', 9),
(31, '1104500031', 'Ana Cristina', 'Maldonado Toledo', 'Femenino', 'ana.maldonado@unl.edu.ec', '2004-04-07', 13),
(32, '1104500032', 'Carolina Estefania', 'Vasquez Jiron', 'Femenino', 'carolina.vasquez@unl.edu.ec', '2003-09-28', 13),
(33, '1104500033', 'Diana Carolina', 'Alvarado Becerra', 'Femenino', 'diana.alvarado@unl.edu.ec', '2002-02-10', 13),
(34, '1104500034', 'Mishell Dayana', 'Poma Salazar', 'Femenino', 'mishell.poma@unl.edu.ec', '2005-07-19', 13),
(35, '1104500035', 'Natalia Beatriz', 'Armijos Luzuriaga', 'Femenino', 'natalia.armijos@unl.edu.ec', '2004-10-05', 13),
(36, '1104500036', 'Rosa Elena', 'Sarango Ordonez', 'Femenino', 'rosa.sarango@unl.edu.ec', '2003-01-31', 3),
(37, '1104500037', 'Tatiana Michelle', 'Yaguana Carpio', 'Femenino', 'tatiana.yaguana@unl.edu.ec', '2004-08-22', 3),
(38, '1104500038', 'Erika Johanna', 'Zambrano Calva', 'Femenino', 'erika.zambrano@unl.edu.ec', '2002-05-06', 3),
(39, '1104500039', 'Paulina Estefania', 'Chamba Rivera', 'Femenino', 'paulina.chamba@unl.edu.ec', '2005-02-27', 3),
(40, '1104500040', 'Jenny Karina', 'Gaona Bravo', 'Femenino', 'jenny.gaona@unl.edu.ec', '2003-11-14', 3),
(41, '1104500041', 'Jorge Luis', 'Pardo Feijoo', 'Masculino', 'jorge.pardo@unl.edu.ec', '2003-06-02', 9),
(42, '1104500042', 'Ricardo Andres', 'Valdez Sigcho', 'Masculino', 'ricardo.valdez@unl.edu.ec', '2004-03-20', 9),
(43, '1104500043', 'Edison Raul', 'Bustamante Naula', 'Masculino', 'edison.bustamante@unl.edu.ec', '2002-09-09', 9),
(44, '1104500044', 'Franklin Omar', 'Castro Jumbo', 'Masculino', 'franklin.castro@unl.edu.ec', '2005-05-23', 9),
(45, '1104500045', 'Alex Patricio', 'Encalada Tamayo', 'Masculino', 'alex.encalada@unl.edu.ec', '2003-12-12', 24),
(46, '1104500046', 'Nelson Geovanny', 'Lalangui Cueva', 'Masculino', 'nelson.lalangui@unl.edu.ec', '2004-07-01', 24),
(47, '1104500047', 'Javier Alejandro', 'Rivas Cuenca', 'Masculino', 'javier.rivas@unl.edu.ec', '2002-04-18', 24),
(48, '1104500048', 'Luis Alberto', 'Jaramillo Villavicencio', 'Masculino', 'luis.jaramillo@unl.edu.ec', '2003-08-30', 24),
(49, '1104500049', 'Santiago Xavier', 'Ramon Abad', 'Masculino', 'santiago.ramon@unl.edu.ec', '2004-02-02', 18),
(50, '1104500050', 'Marlon Geovanny', 'Pesantez Cordova', 'Masculino', 'marlon.pesantez@unl.edu.ec', '2003-10-16', 18),
(51, '1104500051', 'Cesar Augusto', 'Sisalima Brito', 'Masculino', 'cesar.sisalima@unl.edu.ec', '2002-07-25', 18),
(52, '1104500052', 'Ivan Fernando', 'Delgado Salto', 'Masculino', 'ivan.delgado@unl.edu.ec', '2005-01-08', 18),
(53, '1104500053', 'Patricio Javier', 'Medina Barba', 'Masculino', 'patricio.medina@unl.edu.ec', '2004-05-31', 11),
(54, '1104500054', 'Gustavo Adolfo', 'Riofrio Ontaneda', 'Masculino', 'gustavo.riofrio@unl.edu.ec', '2003-03-03', 11),
(55, '1104500055', 'Hector Manuel', 'Troya Eras', 'Masculino', 'hector.troya@unl.edu.ec', '2002-11-19', 11),
(56, '1104500056', 'Roberto Carlos', 'Cartuche Vacacela', 'Masculino', 'roberto.cartuche@unl.edu.ec', '2004-09-27', 11);

-- -----------------------------------------------------
-- Inscripcion_Carrera (11 carreras inscritas, cada una con su delegado)
-- -----------------------------------------------------
INSERT INTO Inscripcion_Carrera
(id_inscripcion, fecha_registro, id_carrera, id_competencia, id_jugador_delegado) VALUES
(1, '2026-10-14', 21, 'IC26', 1),
(2, '2026-10-14', 16, 'IC26', 6),
(3, '2026-10-15', 12, 'IC26', 11),
(4, '2026-10-15', 1, 'IC26', 16),
(5, '2026-10-16', 17, 'IC26', 21),
(6, '2026-10-16', 9, 'IC26', 26),
(7, '2026-10-19', 13, 'IC26', 31),
(8, '2026-10-20', 3, 'IC26', 36),
(9, '2026-10-22', 24, 'IC26', 45),
(10, '2026-10-26', 18, 'IC26', 49),
(11, '2026-10-29', 11, 'IC26', 53);

-- -----------------------------------------------------
-- Nomina_jugador (id_nomina, id_jugador, id_inscripcion_carrera)
-- -----------------------------------------------------
INSERT INTO Nomina_jugador (id_nomina, id_jugador, id_inscripcion_carrera) VALUES
(1, 1, 1), (2, 2, 1), (3, 3, 1), (4, 4, 1), (5, 5, 1),
(6, 6, 2), (7, 7, 2), (8, 8, 2), (9, 9, 2), (10, 10, 2),
(11, 11, 3), (12, 12, 3), (13, 13, 3), (14, 14, 3), (15, 15, 3),
(16, 16, 4), (17, 17, 4), (18, 18, 4), (19, 19, 4), (20, 20, 4),
(21, 21, 5), (22, 22, 5), (23, 23, 5), (24, 24, 5), (25, 25, 5),
(26, 26, 6), (27, 27, 6), (28, 28, 6), (29, 29, 6), (30, 30, 6),
(31, 31, 7), (32, 32, 7), (33, 33, 7), (34, 34, 7), (35, 35, 7),
(36, 36, 8), (37, 37, 8), (38, 38, 8), (39, 39, 8), (40, 40, 8),
(41, 41, 6), (42, 42, 6), (43, 43, 6), (44, 44, 6),
(45, 45, 9), (46, 46, 9), (47, 47, 9), (48, 48, 9),
(49, 49, 10), (50, 50, 10), (51, 51, 10), (52, 52, 10),
(53, 53, 11), (54, 54, 11), (55, 55, 11), (56, 56, 11);

-- -----------------------------------------------------
-- Disciplina (4)
-- -----------------------------------------------------
INSERT INTO Disciplina (id_disciplina, nombre, modalidad, isGrupal) VALUES
(1, 'Atletismo', 'Individual y relevos', FALSE),
(2, 'Baloncesto', 'Equipos', TRUE),
(3, 'Ecuavoley', 'Equipos', TRUE),
(4, 'Futbol 9', 'Equipos', TRUE);

-- -----------------------------------------------------
-- Presupuesto (valores del PDF)
-- -----------------------------------------------------
INSERT INTO Presupuesto (id_presupuesto, valor_total, id_disciplina) VALUES
(1, 144, 1),
(2, 370, 2),
(3, 208, 3),
(4, 520, 4);

INSERT INTO Presupuesto_detalle
(id_presupuesto_detalle, concepto, cantidad, valor_unitario, id_presupuesto_disciplina) VALUES
(1, 'Medallas', 48, 3, 1),
(2, 'Medallas', 90, 3, 2),
(3, 'Trofeo', 2, 50, 2),
(4, 'Medallas', 36, 3, 3),
(5, 'Trofeo', 2, 50, 3),
(6, 'Canecas de pintura blanca', 2, 30, 4),
(7, 'Medallas', 120, 3, 4),
(8, 'Trofeo', 2, 50, 4);

-- -----------------------------------------------------
-- Categoria (14: generos y pruebas de atletismo por genero)
-- -----------------------------------------------------
INSERT INTO Categoria (id_categoria, nombre) VALUES
(1, 'Damas'),
(2, 'Varones'),
(3, '80 metros planos Damas'),
(4, '80 metros planos Varones'),
(5, '100 metros planos Damas'),
(6, '100 metros planos Varones'),
(7, '800 metros planos Damas'),
(8, '800 metros planos Varones'),
(9, 'Relevos 4x100 metros Damas'),
(10, 'Relevos 4x100 metros Varones'),
(11, '3000 metros planos Damas'),
(12, '5000 metros planos Varones'),
(13, 'Lanzamiento de jabalina Damas'),
(14, 'Lanzamiento de jabalina Varones');

-- -----------------------------------------------------
-- Disciplina_categoria
--  1-12  Atletismo (pruebas)
--  13-14 Baloncesto (Damas, Varones)
--  15-16 Ecuavoley  (Damas, Varones)
--  17-18 Futbol 9   (Damas, Varones)
-- -----------------------------------------------------
INSERT INTO Disciplina_categoria (id_disciplina_categoria, id_disciplina, id_categoria) VALUES
(1, 1, 3), (2, 1, 4), (3, 1, 5), (4, 1, 6), (5, 1, 7), (6, 1, 8),
(7, 1, 9), (8, 1, 10), (9, 1, 11), (10, 1, 12), (11, 1, 13), (12, 1, 14),
(13, 2, 1), (14, 2, 2),
(15, 3, 1), (16, 3, 2),
(17, 4, 1), (18, 4, 2);

-- -----------------------------------------------------
-- Jugador_categoria
--  jugadores 1-20  -> Futbol 9 Varones     (dc 18)
--  jugadores 21-40 -> Baloncesto Damas     (dc 13)
--  jugadores 41-56 -> Relevos 4x100 Varones (dc 8)
-- -----------------------------------------------------
INSERT INTO Jugador_categoria (id_jugador_categoria, id_nomina_jugador, id_disciplina_categoria) VALUES
(1, 1, 18), (2, 2, 18), (3, 3, 18), (4, 4, 18), (5, 5, 18),
(6, 6, 18), (7, 7, 18), (8, 8, 18), (9, 9, 18), (10, 10, 18),
(11, 11, 18), (12, 12, 18), (13, 13, 18), (14, 14, 18), (15, 15, 18),
(16, 16, 18), (17, 17, 18), (18, 18, 18), (19, 19, 18), (20, 20, 18),
(21, 21, 13), (22, 22, 13), (23, 23, 13), (24, 24, 13), (25, 25, 13),
(26, 26, 13), (27, 27, 13), (28, 28, 13), (29, 29, 13), (30, 30, 13),
(31, 31, 13), (32, 32, 13), (33, 33, 13), (34, 34, 13), (35, 35, 13),
(36, 36, 13), (37, 37, 13), (38, 38, 13), (39, 39, 13), (40, 40, 13),
(41, 41, 8), (42, 42, 8), (43, 43, 8), (44, 44, 8),
(45, 45, 8), (46, 46, 8), (47, 47, 8), (48, 48, 8),
(49, 49, 8), (50, 50, 8), (51, 51, 8), (52, 52, 8),
(53, 53, 8), (54, 54, 8), (55, 55, 8), (56, 56, 8);

-- -----------------------------------------------------
-- Fase
-- -----------------------------------------------------
INSERT INTO Fase (id_fase, nombre, tipo, id_disciplina_categoria) VALUES
(1, 'Fase de grupos', 'Todos contra todos', 18),
(2, 'Final', 'Eliminacion simple', 18),
(3, 'Fase de grupos', 'Todos contra todos', 13),
(4, 'Final', 'Eliminacion simple', 13),
(5, 'Final cronometrada', 'Clasificacion por tiempo', 8);

-- -----------------------------------------------------
-- Ronda
-- -----------------------------------------------------
INSERT INTO Ronda (id_ronda, nombre, id_fase, numero) VALUES
(1, 'Jornada 1', 1, 1),
(2, 'Jornada 2', 1, 2),
(3, 'Jornada 3', 1, 3),
(4, 'Final', 2, 1),
(5, 'Jornada 1', 3, 1),
(6, 'Jornada 2', 3, 2),
(7, 'Jornada 3', 3, 3),
(8, 'Final', 4, 1),
(9, 'Final', 5, 1);

-- -----------------------------------------------------
-- Grupo (ganador = id_equipo que gano la fase de grupos / serie)
-- -----------------------------------------------------
INSERT INTO Grupo (id_grupo, nombre, id_disciplina_categoria, ganador) VALUES
(1, 'Grupo A', 18, 4),
(2, 'Grupo A', 13, 6),
(3, 'Serie unica', 8, 9);

-- -----------------------------------------------------
-- Equipo
-- -----------------------------------------------------
INSERT INTO Equipo (id_equipo, nombre, numIntegrantes, id_grupo, puesto_en_grupo) VALUES
(1, 'Computacion FC', 5, 1, 2),
(2, 'Medicina United', 5, 1, 3),
(3, 'Derecho FC', 5, 1, 4),
(4, 'Agronomia FC', 5, 1, 1),
(5, 'Enfermeria Basket', 5, 2, 2),
(6, 'PAFD Basket', 5, 2, 1),
(7, 'Economia Basket', 5, 2, 3),
(8, 'Ambiental Basket', 5, 2, 4),
(9, 'PAFD Relevos', 4, 3, 1),
(10, 'Civil Relevos', 4, 3, 2),
(11, 'Odontologia Relevos', 4, 3, 3),
(12, 'Admin Relevos', 4, 3, 4);

-- -----------------------------------------------------
-- Equipo_jugador (id_equipo_jugador, id_equipo, id_jugador_categoria)
-- -----------------------------------------------------
INSERT INTO Equipo_jugador (id_equipo_jugador, id_equipo, id_jugador_categoria) VALUES
(1, 1, 1), (2, 1, 2), (3, 1, 3), (4, 1, 4), (5, 1, 5),
(6, 2, 6), (7, 2, 7), (8, 2, 8), (9, 2, 9), (10, 2, 10),
(11, 3, 11), (12, 3, 12), (13, 3, 13), (14, 3, 14), (15, 3, 15),
(16, 4, 16), (17, 4, 17), (18, 4, 18), (19, 4, 19), (20, 4, 20),
(21, 5, 21), (22, 5, 22), (23, 5, 23), (24, 5, 24), (25, 5, 25),
(26, 6, 26), (27, 6, 27), (28, 6, 28), (29, 6, 29), (30, 6, 30),
(31, 7, 31), (32, 7, 32), (33, 7, 33), (34, 7, 34), (35, 7, 35),
(36, 8, 36), (37, 8, 37), (38, 8, 38), (39, 8, 39), (40, 8, 40),
(41, 9, 41), (42, 9, 42), (43, 9, 43), (44, 9, 44),
(45, 10, 45), (46, 10, 46), (47, 10, 47), (48, 10, 48),
(49, 11, 49), (50, 11, 50), (51, 11, 51), (52, 11, 52),
(53, 12, 53), (54, 12, 54), (55, 12, 55), (56, 12, 56);

-- -----------------------------------------------------
-- Encuentro_Deportivo
--  1-7   Futbol 9 Varones (6 de grupo + final)
--  8-14  Baloncesto Damas (6 de grupo + final)
--  15    Relevos 4x100 Varones
-- -----------------------------------------------------
INSERT INTO Encuentro_Deportivo
(id_encuentro_deportivo, duracion, fecha, lugar, id_disciplina_categoria, tipo, hora, id_ronda) VALUES
(1, 60, '2026-11-06', 'Campus deportivo UNL', 18, 'Fase de grupos', '2026-11-06 08:00:00', 1),
(2, 60, '2026-11-06', 'Campus deportivo UNL', 18, 'Fase de grupos', '2026-11-06 09:30:00', 1),
(3, 60, '2026-11-07', 'Campus deportivo UNL', 18, 'Fase de grupos', '2026-11-07 08:00:00', 2),
(4, 60, '2026-11-07', 'Campus deportivo UNL', 18, 'Fase de grupos', '2026-11-07 09:30:00', 2),
(5, 60, '2026-11-08', 'Campus deportivo UNL', 18, 'Fase de grupos', '2026-11-08 08:00:00', 3),
(6, 60, '2026-11-08', 'Campus deportivo UNL', 18, 'Fase de grupos', '2026-11-08 09:30:00', 3),
(7, 60, '2026-11-17', 'Campus deportivo UNL', 18, 'Final', '2026-11-17 10:00:00', 4),
(8, 50, '2026-11-06', 'Campus deportivo UNL', 13, 'Fase de grupos', '2026-11-06 11:00:00', 5),
(9, 50, '2026-11-06', 'Campus deportivo UNL', 13, 'Fase de grupos', '2026-11-06 12:00:00', 5),
(10, 50, '2026-11-07', 'Campus deportivo UNL', 13, 'Fase de grupos', '2026-11-07 11:00:00', 6),
(11, 50, '2026-11-07', 'Campus deportivo UNL', 13, 'Fase de grupos', '2026-11-07 12:00:00', 6),
(12, 50, '2026-11-08', 'Campus deportivo UNL', 13, 'Fase de grupos', '2026-11-08 11:00:00', 7),
(13, 50, '2026-11-08', 'Campus deportivo UNL', 13, 'Fase de grupos', '2026-11-08 12:00:00', 7),
(14, 50, '2026-11-17', 'Campus deportivo UNL', 13, 'Final', '2026-11-17 12:00:00', 8),
(15, 2, '2026-11-06', 'Pista Atletica UNL', 8, 'Final', '2026-11-06 16:45:00', 9);

-- -----------------------------------------------------
-- Equipo_Encuentro_Deportivo (id_equipo_ed, id_equipo, id_partido)
-- -----------------------------------------------------
INSERT INTO Equipo_Encuentro_Deportivo (id_equipo_ed, id_equipo, id_partido) VALUES
(1, 1, 1), (2, 2, 1),
(3, 3, 2), (4, 4, 2),
(5, 1, 3), (6, 3, 3),
(7, 2, 4), (8, 4, 4),
(9, 1, 5), (10, 4, 5),
(11, 2, 6), (12, 3, 6),
(13, 4, 7), (14, 1, 7),
(15, 5, 8), (16, 6, 8),
(17, 7, 9), (18, 8, 9),
(19, 5, 10), (20, 7, 10),
(21, 6, 11), (22, 8, 11),
(23, 5, 12), (24, 8, 12),
(25, 6, 13), (26, 7, 13),
(27, 6, 14), (28, 5, 14),
(29, 9, 15), (30, 10, 15), (31, 11, 15), (32, 12, 15);

-- -----------------------------------------------------
-- Arbitro (1-3 futbol, 4-6 baloncesto, 7-8 atletismo)
-- -----------------------------------------------------
INSERT INTO Arbitro (id_arbitro, cedula, nombres, apellidos, genero, licencia) VALUES
(1, '1105100001', 'Hugo Armando', 'Calderon Vivar', 'MASC', 'FEF-0101'),
(2, '1105100002', 'Ramiro Gustavo', 'Espinoza Lojan', 'MASC', 'FEF-0102'),
(3, '1105100003', 'Mariana Isabel', 'Torres Quinde', 'FEM', 'FEF-0103'),
(4, '1105100004', 'Rolando Vicente', 'Aguilar Cabrera', 'MASC', 'FEB-0201'),
(5, '1105100005', 'Silvia Patricia', 'Ochoa Paredes', 'FEM', 'FEB-0202'),
(6, '1105100006', 'Marcelo Teodoro', 'Leon Sarmiento', 'MASC', 'FEB-0203'),
(7, '1105100007', 'Carmen Rosa', 'Idrovo Valarezo', 'FEM', 'VIN-0301'),
(8, '1105100008', 'Luis Eduardo', 'Ruiz Cabrera', 'MASC', 'VIN-0302');

-- -----------------------------------------------------
-- Arbitro_Encuentro_Deportivo
-- -----------------------------------------------------
INSERT INTO Arbitro_Encuentro_Deportivo
(id_arbitro_encuentro_deportivo, id_arbitro, id_encuentro_deportivo) VALUES
(1, 1, 1), (2, 2, 1), (3, 2, 2), (4, 3, 2), (5, 1, 3), (6, 3, 3), (7, 1, 4),
(8, 2, 4), (9, 2, 5), (10, 3, 5), (11, 1, 6), (12, 3, 6), (13, 1, 7), (14, 2, 7),
(15, 4, 8), (16, 5, 8), (17, 5, 9), (18, 6, 9), (19, 4, 10), (20, 6, 10),
(21, 4, 11), (22, 5, 11), (23, 5, 12), (24, 6, 12), (25, 4, 13), (26, 6, 13),
(27, 4, 14), (28, 5, 14),
(29, 7, 15), (30, 8, 15);

-- -----------------------------------------------------
-- Resultado
--  Rondas de grupos: posicion 1 = gano el partido, 2 = perdio
--  Ronda "Final": posicion = lugar final en la categoria (premiacion)
-- -----------------------------------------------------
INSERT INTO Resultado (id_resultado, fecha, posicion, descripcion, id_equipo, id_ronda) VALUES
-- Futbol 9 Varones: fase de grupos
(1, '2026-11-06', 1, 'Victoria 2-1 vs Medicina United', 1, 1),
(2, '2026-11-06', 2, 'Derrota 1-2 vs Computacion FC', 2, 1),
(3, '2026-11-06', 2, 'Derrota 0-3 vs Agronomia FC', 3, 1),
(4, '2026-11-06', 1, 'Victoria 3-0 vs Derecho FC', 4, 1),
(5, '2026-11-07', 1, 'Victoria 3-0 vs Derecho FC', 1, 2),
(6, '2026-11-07', 2, 'Derrota 0-3 vs Computacion FC', 3, 2),
(7, '2026-11-07', 2, 'Derrota 1-2 vs Agronomia FC', 2, 2),
(8, '2026-11-07', 1, 'Victoria 2-1 vs Medicina United', 4, 2),
(9, '2026-11-08', 2, 'Derrota 1-2 vs Agronomia FC', 1, 3),
(10, '2026-11-08', 1, 'Victoria 2-1 vs Computacion FC', 4, 3),
(11, '2026-11-08', 1, 'Victoria 2-1 vs Derecho FC', 2, 3),
(12, '2026-11-08', 2, 'Derrota 1-2 vs Medicina United', 3, 3),
-- Futbol 9 Varones: final y premiacion
(13, '2026-11-17', 1, 'Campeon: victoria 2-1 vs Agronomia FC. Trofeo y medalla de oro', 1, 4),
(14, '2026-11-17', 2, 'Subcampeon: derrota 1-2 vs Computacion FC. Medalla de plata', 4, 4),
(15, '2026-11-17', 3, 'Tercer lugar por clasificacion en fase de grupos. Medalla de bronce', 2, 4),
-- Baloncesto Damas: fase de grupos
(16, '2026-11-06', 2, 'Derrota 45-52 vs PAFD Basket', 5, 5),
(17, '2026-11-06', 1, 'Victoria 52-45 vs Enfermeria Basket', 6, 5),
(18, '2026-11-06', 1, 'Victoria 50-38 vs Ambiental Basket', 7, 5),
(19, '2026-11-06', 2, 'Derrota 38-50 vs Economia Basket', 8, 5),
(20, '2026-11-07', 1, 'Victoria 55-48 vs Economia Basket', 5, 6),
(21, '2026-11-07', 2, 'Derrota 48-55 vs Enfermeria Basket', 7, 6),
(22, '2026-11-07', 1, 'Victoria 60-41 vs Ambiental Basket', 6, 6),
(23, '2026-11-07', 2, 'Derrota 41-60 vs PAFD Basket', 8, 6),
(24, '2026-11-08', 1, 'Victoria 58-44 vs Ambiental Basket', 5, 7),
(25, '2026-11-08', 2, 'Derrota 44-58 vs Enfermeria Basket', 8, 7),
(26, '2026-11-08', 1, 'Victoria 55-48 vs Economia Basket', 6, 7),
(27, '2026-11-08', 2, 'Derrota 48-55 vs PAFD Basket', 7, 7),
-- Baloncesto Damas: final y premiacion
(28, '2026-11-17', 1, 'Campeon: victoria 51-49 vs PAFD Basket. Trofeo y medalla de oro', 5, 8),
(29, '2026-11-17', 2, 'Subcampeon: derrota 49-51 vs Enfermeria Basket. Medalla de plata', 6, 8),
(30, '2026-11-17', 3, 'Tercer lugar por clasificacion en fase de grupos. Medalla de bronce', 7, 8),
-- Atletismo Relevos 4x100 Varones: final cronometrada y premiacion
(31, '2026-11-06', 1, 'Tiempo 47.85 s. Medalla de oro', 9, 9),
(32, '2026-11-06', 2, 'Tiempo 48.40 s. Medalla de plata', 10, 9),
(33, '2026-11-06', 3, 'Tiempo 49.12 s. Medalla de bronce', 11, 9),
(34, '2026-11-06', 4, 'Tiempo 51.03 s. Sin medalla', 12, 9);

-- =====================================================
-- CONSULTA DE VERIFICACION: podio por disciplina y categoria
-- =====================================================
-- SELECT d.nombre AS disciplina, c.nombre AS categoria,
--        r.posicion, e.nombre AS equipo, r.descripcion
-- FROM Resultado r
-- JOIN Equipo e ON e.id_equipo = r.id_equipo
-- JOIN Ronda ro ON ro.id_ronda = r.id_ronda
-- JOIN Fase f ON f.id_fase = ro.id_fase
-- JOIN Disciplina_categoria dc ON dc.id_disciplina_categoria = f.id_disciplina_categoria
-- JOIN Disciplina d ON d.id_disciplina = dc.id_disciplina
-- JOIN Categoria c ON c.id_categoria = dc.id_categoria
-- WHERE ro.nombre = 'Final' AND r.posicion <= 3
-- ORDER BY d.nombre, c.nombre, r.posicion;
