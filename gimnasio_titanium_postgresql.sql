-- Gianfranco Maximiliano Quispe Pinto 
-- 06/03/2026
CREATE TABLE Cliente(
    idC SERIAL PRIMARY KEY,
    tipoDocumC VARCHAR(20),
    nroDocumC VARCHAR(20),
    nombresC VARCHAR(50),
    paternoC VARCHAR(50),
    maternoC VARCHAR(50),
    generoC CHAR(1),
    fechaNacimC DATE,
    enfermedadesC VARCHAR(100),
    celularC VARCHAR(15)
);

CREATE TABLE Disciplina(
    idD SERIAL PRIMARY KEY,
    nombreD VARCHAR(50),
    descripcionD VARCHAR(100)
);

CREATE TABLE GrupoDisciplina(
    idG SERIAL PRIMARY KEY,
    nombreG VARCHAR(50),
    fechaInicioG DATE,
    fechaFinG DATE,
    idD INT,
    FOREIGN KEY(idD) REFERENCES Disciplina(idD)
);

CREATE TABLE Asistencia(
    idA SERIAL PRIMARY KEY,
    fechaA DATE,
    diaA VARCHAR(20),
    esferiadoA BOOLEAN,
    asistioA BOOLEAN,
    horaEntradaA TIME,
    idC INT,
    idG INT,
    FOREIGN KEY(idC) REFERENCES Cliente(idC),
    FOREIGN KEY(idG) REFERENCES GrupoDisciplina(idG)
);

INSERT INTO Disciplina(nombreD,descripcionD) VALUES
('Crossfit','Entrenamiento intenso'),
('Yoga','Relajacion y estiramiento'),
('Spinning','Ciclismo en interior'),
('Zumba','Baile aerobico'),
('Musculacion','Entrenamiento con pesas');

INSERT INTO Cliente(tipoDocumC,nroDocumC,nombresC,paternoC,maternoC,generoC,fechaNacimC,enfermedadesC,celularC) VALUES
('DNI','12345678','Juan','Perez','Lopez','M','2000-05-10','Ninguna','987654321'),
('DNI','23456789','Maria','Gomez','Rojas','F','1999-08-15','Asma','912345678'),
('DNI','34567890','Carlos','Diaz','Torres','M','2001-02-20','Ninguna','923456789'),
('DNI','45678901','Ana','Ramirez','Soto','F','1998-11-05','Diabetes','934567890'),
('DNI','56789012','Luis','Fernandez','Vega','M','2002-07-12','Ninguna','945678901');

INSERT INTO GrupoDisciplina(nombreG,fechaInicioG,fechaFinG,idD) VALUES
('Grupo Crossfit A','2026-03-01','2026-06-01',1),
('Grupo Yoga B','2026-03-01','2026-06-01',2),
('Grupo Spinning C','2026-03-01','2026-06-01',3),
('Grupo Zumba D','2026-03-01','2026-06-01',4),
('Grupo Musculacion E','2026-03-01','2026-06-01',5);

INSERT INTO Asistencia(fechaA,diaA,esferiadoA,asistioA,horaEntradaA,idC,idG) VALUES
('2026-03-05','Miercoles',false,true,'08:00',1,1),
('2026-03-05','Miercoles',false,true,'09:00',2,2),
('2026-03-05','Miercoles',false,false,'10:00',3,3),
('2026-03-05','Miercoles',false,true,'11:00',4,4),
('2026-03-05','Miercoles',false,true,'12:00',5,5);

SELECT * FROM Cliente;
SELECT * FROM Disciplina;
SELECT * FROM GrupoDisciplina;
SELECT * FROM Asistencia;
