-- ===============================
-- CREACIÓN DE TABLAS
-- ===============================

CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    numero_empleado VARCHAR(20) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido_paterno VARCHAR(50) NOT NULL,
    apellido_materno VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    genero ENUM('M','F','O') NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    estatus ENUM('activo','inactivo') NOT NULL,
    id_departamento INT NOT NULL,
    id_puesto INT NOT NULL,
    salario_base DECIMAL(10,2) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE departamentos (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL,
    descripcion TEXT NOT NULL,
    presupuesto DECIMAL(12,2) NOT NULL,
    ubicacion VARCHAR(150) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE puestos (
    id_puesto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_puesto VARCHAR(100) NOT NULL,
    descripcion TEXT NOT NULL,
    salario_minimo DECIMAL(10,2) NOT NULL,
    salario_maximo DECIMAL(10,2) NOT NULL,
    nivel VARCHAR(50) NOT NULL,
    area_funcional VARCHAR(100) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE nomina (
    id_nomina INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    periodo_ano YEAR NOT NULL,
    periodo_mes TINYINT UNSIGNED NOT NULL CHECK (periodo_mes BETWEEN 1 AND 12),
    salario_base DECIMAL(10,2) NOT NULL,
    horas_extra INT NOT NULL,
    bonos DECIMAL(10,2) NOT NULL,
    comisiones DECIMAL(10,2) NOT NULL,
    deducciones_fiscales DECIMAL(10,2) NOT NULL,
    salario_neto DECIMAL(10,2) NOT NULL,
    fecha_pago DATE NOT NULL,
    estatus_pago ENUM('pendiente','pagado') NOT NULL
);

CREATE TABLE evaluaciones (
    id_evaluacion INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    fecha_evaluacion DATE NOT NULL,
    periodo_ano YEAR NOT NULL,
    puntuacion_total DECIMAL(5,2) NOT NULL,
    comentarios TEXT,
    objetivos_cumplidos TEXT,
    areas_mejora TEXT,
    recomendaciones TEXT
);

CREATE TABLE capacitaciones (
    id_capacitacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_curso VARCHAR(150) NOT NULL,
    descripcion TEXT NOT NULL,
    proveedor VARCHAR(100) NOT NULL,
    duracion_horas INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    modalidad ENUM('online','presencial','mixta') NOT NULL,
    estatus ENUM('pendiente','en_progreso','finalizado') NOT NULL
);

CREATE TABLE empleado_capacitaciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    id_capacitacion INT NOT NULL,
    fecha_inscripcion DATE NOT NULL,
    estatus_participacion ENUM('inscrito','en_curso','completado') NOT NULL,
    calificacion DECIMAL(5,2)
);

CREATE TABLE vacaciones (
    id_vacacion INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    dias_solicitados INT NOT NULL,
    motivo TEXT,
    estatus ENUM('pendiente','aprobado','rechazado') NOT NULL
);

CREATE TABLE asistencias (
    id_asistencia INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    fecha DATE NOT NULL,
    hora_entrada TIME NOT NULL,
    hora_salida TIME NOT NULL,
    minutos_tarde INT NOT NULL,
    observaciones TEXT
);


ALTER TABLE empleados
  ADD CONSTRAINT fk_empleado_departamento FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento),
  ADD CONSTRAINT fk_empleado_puesto FOREIGN KEY (id_puesto) REFERENCES puestos(id_puesto);

ALTER TABLE nomina
  ADD CONSTRAINT fk_nomina_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado);

ALTER TABLE evaluaciones
  ADD CONSTRAINT fk_eval_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado);

ALTER TABLE empleado_capacitaciones
  ADD CONSTRAINT fk_emp_cap_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),
  ADD CONSTRAINT fk_emp_cap_capacitacion FOREIGN KEY (id_capacitacion) REFERENCES capacitaciones(id_capacitacion);

ALTER TABLE vacaciones
  ADD CONSTRAINT fk_vacaciones_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado);

ALTER TABLE asistencias
  ADD CONSTRAINT fk_asistencias_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado);

-- Departamentos
INSERT INTO departamentos (nombre_departamento, descripcion, presupuesto, ubicacion)
VALUES
('Recursos Humanos', 'Encargado de la gestión de personal', 500000.00, 'Edificio A - Piso 2'),
('Finanzas', 'Gestión de presupuestos y contabilidad', 1200000.00, 'Edificio B - Piso 3'),
('TI', 'Soporte técnico y desarrollo de sistemas', 800000.00, 'Edificio C - Piso 1'),
('Ventas', 'Encargado de comercialización y clientes', 1000000.00, 'Edificio D - Piso 4');

-- Puestos
INSERT INTO puestos (nombre_puesto, descripcion, salario_minimo, salario_maximo, nivel, area_funcional)
VALUES
('Analista de Recursos Humanos', 'Gestiona procesos de reclutamiento y selección', 12000.00, 20000.00, 'Junior', 'RRHH'),
('Contador General', 'Encargado de estados financieros', 15000.00, 30000.00, 'Senior', 'Finanzas'),
('Desarrollador Backend', 'Crea y mantiene APIs y sistemas internos', 18000.00, 35000.00, 'Semi-Senior', 'TI'),
('Ejecutivo de Ventas', 'Gestiona cartera de clientes y ventas', 10000.00, 25000.00, 'Junior', 'Ventas');

-- Empleados
INSERT INTO empleados (numero_empleado, nombre, apellido_paterno, apellido_materno, email, telefono, fecha_nacimiento, genero, direccion, fecha_ingreso, estatus, id_departamento, id_puesto, salario_base)
VALUES
('EMP001', 'Carlos', 'Pérez', 'Gómez', 'carlos.perez@empresa.com', '5551234567', '1990-05-12', 'M', 'Av. Reforma 123, CDMX', '2020-03-15', 'activo', 1, 1, 15000.00),
('EMP002', 'Ana', 'Martínez', 'Lopez', 'ana.martinez@empresa.com', '5559876543', '1988-08-25', 'F', 'Calle Juárez 456, CDMX', '2019-07-10', 'activo', 2, 2, 22000.00),
('EMP003', 'Luis', 'Ramírez', 'Sánchez', 'luis.ramirez@empresa.com', '5556543210', '1995-11-30', 'M', 'Col. Roma 789, CDMX', '2021-01-05', 'activo', 3, 3, 25000.00),
('EMP004', 'María', 'Hernández', 'Torres', 'maria.hernandez@empresa.com', '5551122334', '1992-03-14', 'F', 'Col. Condesa 321, CDMX', '2022-05-22', 'activo', 4, 4, 18000.00);

-- Nómina
INSERT INTO nomina (id_empleado, periodo_ano, periodo_mes, salario_base, horas_extra, bonos, comisiones, deducciones_fiscales, salario_neto, fecha_pago, estatus_pago)
VALUES
(1, 2025, 1, 15000.00, 5, 2000.00, 0.00, 2500.00, 14500.00, '2025-01-31', 'pagado'),
(2, 2025, 1, 22000.00, 0, 3000.00, 0.00, 4000.00, 21000.00, '2025-01-31', 'pagado'),
(3, 2025, 1, 25000.00, 10, 1500.00, 0.00, 5000.00, 21500.00, '2025-01-31', 'pendiente');

-- Evaluaciones
INSERT INTO evaluaciones (id_empleado, fecha_evaluacion, periodo_ano, puntuacion_total, comentarios, objetivos_cumplidos, areas_mejora, recomendaciones)
VALUES
(1, '2024-12-15', 2024, 88.50, 'Buen desempeño en reclutamiento', 'Cumplió metas de selección', 'Comunicación interna', 'Participar en capacitaciones de liderazgo'),
(2, '2024-12-20', 2024, 92.00, 'Gran control en finanzas', 'Entregó reportes a tiempo', 'Uso de nuevas herramientas contables', 'Curso avanzado de Excel'),
(3, '2024-12-22', 2024, 79.00, 'Buen desarrollo de sistemas', 'Finalizó proyectos en backend', 'Mejorar tiempos de entrega', 'Capacitación en microservicios');

-- Capacitaciones
INSERT INTO capacitaciones (nombre_curso, descripcion, proveedor, duracion_horas, fecha_inicio, modalidad, estatus)
VALUES
('Liderazgo Organizacional', 'Curso de habilidades directivas', 'Universidad X', 40, '2025-02-10', 'presencial', 'en_progreso'),
('Finanzas Avanzadas', 'Optimización de presupuestos y costos', 'Instituto Y', 30, '2025-03-01', 'online', 'pendiente'),
('Desarrollo en Python', 'Automatización de procesos con Python', 'Platzi', 50, '2025-01-20', 'mixta', 'finalizado');

-- Relación empleados-capacitaciones
INSERT INTO empleado_capacitaciones (id_empleado, id_capacitacion, fecha_inscripcion, estatus_participacion, calificacion)
VALUES
(1, 1, '2025-02-01', 'en_curso', NULL),
(2, 2, '2025-02-15', 'inscrito', NULL),
(3, 3, '2025-01-10', 'completado', 95.00);

-- Vacaciones
INSERT INTO vacaciones (id_empleado, fecha_inicio, fecha_fin, dias_solicitados, motivo, estatus)
VALUES
(1, '2025-04-01', '2025-04-10', 10, 'Vacaciones familiares', 'aprobado'),
(2, '2025-05-15', '2025-05-20', 6, 'Viaje personal', 'pendiente'),
(3, '2025-06-05', '2025-06-12', 8, 'Descanso por salud', 'rechazado');

-- Asistencias
INSERT INTO asistencias (id_empleado, fecha, hora_entrada, hora_salida, minutos_tarde, observaciones)
VALUES
(1, '2025-02-20', '09:10:00', '18:00:00', 10, 'Llegó tarde por tráfico'),
(2, '2025-02-20', '08:55:00', '17:50:00', 0, 'Cumplió jornada completa'),
(3, '2025-02-20', '09:30:00', '18:10:00', 30, 'Llegó tarde varias veces');



