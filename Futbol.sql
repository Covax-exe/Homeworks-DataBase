-- Tabla Entrenador
CREATE TABLE Entrenador (
  IdEntrenador SERIAL PRIMARY KEY,  -- Clave primaria
  Nombre VARCHAR(255) NOT NULL
);

-- Tabla Equipo
CREATE TABLE Equipo (
  idEquipo SERIAL PRIMARY KEY,  -- Clave primaria
  mes VARCHAR(255) NOT NULL,
  año VARCHAR(255) NOT NULL,
  idEntrenador INT NOT NULL,
  FOREIGN KEY (IdEntrenador) REFERENCES Entrenador(IdEntrenador)  -- Clave foranea a Entrenador
);

-- Tabla Posicion
CREATE TABLE Posicion (
  idposicion SERIAL PRIMARY KEY,  -- Clave primaria
  tipoPosicion VARCHAR(255) NOT NULL
);

-- Tabla Jugador
CREATE TABLE Jugador (
  idJugador SERIAL PRIMARY KEY,  -- Clave primaria
  nombres VARCHAR(255) NOT NULL,
  idPosicion INT NOT NULL,
  idEquipo INT NOT NULL,
  FOREIGN KEY (idPosicion) REFERENCES Posicion(idPosicion),  -- Clave foranea a Posicion
  FOREIGN KEY (idEquipo) REFERENCES Equipo(idEquipo)  -- Clave foranea a Equipo
);

-- Tabla Partido
CREATE TABLE Partido (
  numeroPartido SERIAL PRIMARY KEY,  -- Clave primaria
  estadio VARCHAR(255) NOT NULL
);

-- Tabla Puntaje
CREATE TABLE Puntaje (
  idPartido INT NOT NULL,
  idEquipo INT NOT NULL,
  valor INT NOT NULL,
  gol VARCHAR(255),
  PRIMARY KEY (idPartido, idEquipo),  -- Clave primaria compuesta
  FOREIGN KEY (idPartido) REFERENCES Partido(numeroPartido),  -- Clave foranea a Partido
  FOREIGN KEY (idEquipo) REFERENCES Equipo(idEquipo)  -- Clave foranea a Equipo
);

-- Tabla Recibe
CREATE TABLE Recibe (
  idPartido INT NOT NULL,
  idJugador INT NOT NULL,
  PRIMARY KEY (idPartido, idJugador),  -- Clave primaria compuesta
  FOREIGN KEY (idPartido) REFERENCES Partido(numeroPartido),  -- Clave foranea a Partido
  FOREIGN KEY (idJugador) REFERENCES Jugador(idJugador)  -- Clave foranea a Jugador
);
