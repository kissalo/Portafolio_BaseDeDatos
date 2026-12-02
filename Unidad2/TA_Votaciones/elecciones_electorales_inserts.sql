INSERTS -- ========================================================= -- 1. PROVINCIA -- ========================================================= 
INSERT INTO provincia (id, nombre) VALUES 
('P01', 'Loja'), 
('P02', 'Azuay'), 
('P03', 'Pichincha'), 
('P04', 'Guayas'); 

-- ========================================================= -- 2. CANTON -- ========================================================= 
INSERT INTO canton (id, nombreCanton, provincia) VALUES 
('CAN001', 'Loja',       'P01'), 
('CAN002', 'Catamayo',   'P01'), 
('CAN003', 'Macará',     'P01'), 
('CAN004', 'Cuenca',     'P02'), 
('CAN005', 'Quito',      'P03'), 
('CAN006', 'Guayaquil',  'P04'); 

-- ========================================================= -- 3. ORGANIZACION POLITICA -- (ORG005 y ORG006 NO tendrán candidatos -> consulta 6) -- ========================================================= 
INSERT INTO organizacionPolitica (id, nombre, siglas, tipo, ambito, 
fechaInscripcion) VALUES 
('ORG001', 'Movimiento Renovación Ciudadana', 'MRC', 'Movimiento', 'Nacional',   
'2018-03-15'), 
('ORG002', 'Partido Unidad Popular',          'PUP', 'Partido',    'Nacional',   
'2012-07-20'), 
('ORG003', 'Movimiento Alianza Andina',       'MAA', 'Movimiento', 'Regional',   
'2019-01-10'), 
('ORG004', 'Partido Futuro Verde',            'PFV', 'Partido',    'Nacional',   
'2016-09-05'), 
('ORG005', 'Movimiento Fuerza Provincial',    'MFP', 'Movimiento', 'Provincial', 
'2020-05-30'), 
('ORG006', 'Partido Horizonte Nacional',      'PHN', 'Partido',    'Nacional',   
'2021-11-12'); 

-- ========================================================= -- 4. DIGNIDAD -- ========================================================= 
INSERT INTO dignidad (id, nombreDignidad, circunscripcionElectoral) VALUES 
('D01', 'Prefecto',                  'Provincial'), 
('D02', 'Alcalde',                   'Cantonal'), 
('D03', 'Concejal',                  'Cantonal'), 
('D04', 'Vocal de Junta Parroquial', 'Parroquial'); 

-- ========================================================= -- 5. CIRCUNSCRIPCION ELECTORAL -- ========================================================= 
INSERT INTO circunscripcionElectoral (id, nombre, tipo, canton) VALUES 
('CIR0001', 'Cantón Loja',                 'Cantonal',   'CAN001'), 
('CIR0002', 'Cantón Catamayo',             'Cantonal',   'CAN002'), 
('CIR0003', 'Cantón Macará',               'Cantonal',   'CAN003'), 
('CIR0004', 'Cantón Cuenca',               'Cantonal',   'CAN004'), 
('CIR0005', 'Cantón Quito',                'Cantonal',   'CAN005'), 
('CIR0006', 'Cantón Guayaquil',            'Cantonal',   'CAN006'), 
('CIR0007', 'Parroquia San Sebastián',     'Parroquial', 'CAN001'); 

-- ========================================================= -- 6. CANDIDATO -- ========================================================= 
INSERT INTO candidato (id, nombres, apellidos, organizacion, dignidad, 
circunscripcion) VALUES -- Alcaldes 
('CND001', 'Carlos',    'Andrade Mora',      'ORG001', 'D02', 'CIR0001'), 
('CND002', 'María',     'Torres Vega',       'ORG002', 'D02', 'CIR0001'), 
('CND003', 'Luis',      'Ordóñez Cueva',     'ORG003', 'D02', 'CIR0001'), 
('CND004', 'Ana',       'Jaramillo Ríos',    'ORG001', 'D02', 'CIR0002'), 
('CND005', 'Pedro',     'Cueva Salinas',     'ORG004', 'D02', 'CIR0002'), 
('CND006', 'Rosa',      'Armijos León',      'ORG002', 'D02', 'CIR0003'), 
('CND007', 'Jorge',     'Salinas Pardo',     'ORG003', 'D02', 'CIR0003'), 
('CND008', 'Diana',     'Vélez Crespo',      'ORG001', 'D02', 'CIR0004'), 
('CND009', 'Fernando',  'Ortiz Barrera',     'ORG002', 'D02', 'CIR0004'), 
('CND010', 'Gabriela',  'Mena Albán',        'ORG004', 'D02', 'CIR0005'), 
('CND011', 'Santiago',  'Paredes Núñez',     'ORG003', 'D02', 'CIR0005'), 
('CND012', 'Verónica',  'Reyes Calderón',    'ORG001', 'D02', 'CIR0006'), 
('CND013', 'Marcos',    'Zambrano Idrovo',   'ORG002', 'D02', 'CIR0006'), -- Prefectos (Loja) 
('CND014', 'Patricia',  'Lima Guerrero',     'ORG001', 'D01', 'CIR0001'), 
('CND015', 'Hernán',    'Castillo Ruiz',     'ORG002', 'D01', 'CIR0001'), -- Concejales 
('CND016', 'Elena',     'Burneo Tapia',      'ORG003', 'D03', 'CIR0001'), 
('CND017', 'Andrés',    'Espinosa Poma',     'ORG004', 'D03', 'CIR0001'), 
('CND020', 'Sofía',     'Granda Jiménez',    'ORG003', 'D03', 'CIR0002'), -- Vocales de junta parroquial 
('CND018', 'Tatiana',   'Guamán Macas',      'ORG001', 'D04', 'CIR0007'), 
('CND019', 'Raúl',      'Pineda Solano',     'ORG002', 'D04', 'CIR0007'); 

-- ========================================================= -- 7. VOTANTE -- ========================================================= 
INSERT INTO votante (id, cedula, nombres, apellidos, circunscripcion) VALUES 
('VOT001', '1100000011', 'Juan',     'Pérez Castro',     'CIR0001'), 
('VOT002', '1100000029', 'Lucía',    'Gómez Valarezo',   'CIR0001'), 
('VOT003', '1100000037', 'Miguel',   'Rojas Aguirre',    'CIR0001'), 
('VOT004', '1100000045', 'Carmen',   'Soto Jaramillo',   'CIR0002'), 
('VOT005', '1100000052', 'Daniel',   'Maza Ochoa',       'CIR0002'), 
('VOT006', '1100000060', 'Paola',    'Granda Luzuriaga', 'CIR0003'), 
('VOT007', '0100000014', 'Esteban',  'Cárdenas Peña',    'CIR0004'), 
('VOT008', '0100000022', 'Valeria',  'Montalván Ruiz',   'CIR0004'), 
('VOT009', '1700000018', 'Ricardo',  'Cevallos Tello',   'CIR0005'), 
('VOT010', '1700000026', 'Andrea',   'Naranjo Páez',     'CIR0005'), 
('VOT011', '0900000010', 'Kevin',    'Briones Mora',     'CIR0006'), 
('VOT012', '1100000078', 'Mónica',   'Ludeña Armijos',   'CIR0007'); 

-- ========================================================= -- 8. RESULTADO OBTENIDO -- (CND019 y CND020 NO tienen resultados -> consulta 12) -- (CND006 y CND007 empatan en Macará -> consulta 10) -- ========================================================= 
INSERT INTO resultadoObtenido (id, candidato, votosObtenidos) VALUES 
('RES001', 'CND001', 15200), 
('RES002', 'CND002', 18400), 
('RES003', 'CND003',  9800), 
('RES004', 'CND004',  6300), 
('RES005', 'CND005',  5100), 
('RES006', 'CND006',  4100), 
('RES007', 'CND007',  4100), 
('RES008', 'CND008', 52000), 
('RES009', 'CND009', 47500), 
('RES010', 'CND010', 120000), 
('RES011', 'CND011', 98000), 
('RES012', 'CND012', 210000), 
('RES013', 'CND013', 195000), 
('RES014', 'CND014', 17300), 
('RES015', 'CND015', 16100), 
('RES016', 'CND016',  7200), 
('RES017', 'CND017',  6500), 
('RES018', 'CND018',  1200);