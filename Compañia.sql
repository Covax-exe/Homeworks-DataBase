-- Tabla Company
CREATE TABLE Company (
  IdCompany INTEGER PRIMARY KEY  -- Clave primaria
);

-- Tabla Staff
CREATE TABLE Staff (
  IdStaff INTEGER PRIMARY KEY,  -- Clave primaria
  Name VARCHAR(255) NOT NULL,
  DateOfBirth DATE,
  Age INTEGER,
  Address VARCHAR(255),
  Phone VARCHAR(50),
  IdCompany INTEGER NOT NULL,
  FOREIGN KEY (IdCompany) REFERENCES Company(IdCompany)  -- Clave foranea hacia Company
);

-- Tabla Task
CREATE TABLE Task (
  IdTask INTEGER PRIMARY KEY,  -- Clave primaria
  Description VARCHAR(255) NOT NULL
);

-- Tabla Work (Relacion de Staff y Company)
CREATE TABLE Work (
  IdStaff INTEGER NOT NULL,
  IdCompany INTEGER NOT NULL,
  Since DATE,
  PRIMARY KEY (IdStaff, IdCompany),  -- Clave primaria compuesta
  FOREIGN KEY (IdStaff) REFERENCES Staff(IdStaff),  -- Clave foranea hacia Staff
  FOREIGN KEY (IdCompany) REFERENCES Company(IdCompany)  -- Clave foranea hacia Company
);

-- Tabla Wife (Relacion de Staff y Wife)
CREATE TABLE Wife (
  IdStaff INTEGER PRIMARY KEY,  -- Clave primaria
  Name VARCHAR(255) NOT NULL,
  FOREIGN KEY (IdStaff) REFERENCES Staff(IdStaff)  -- Clave foranea hacia Staff
);

-- Tabla Child (Relacion de Staff y Child)
CREATE TABLE Child (
  IdStaff INTEGER NOT NULL,
  Name VARCHAR(255) NOT NULL,
  PRIMARY KEY (IdStaff, Name),  -- Clave primaria compuesta
  FOREIGN KEY (IdStaff) REFERENCES Staff(IdStaff)  -- Clave foranea hacia Staff
);

-- Tabla StaffTask (Relacion de Staff y Task)
CREATE TABLE StaffTask (
  IdStaff INTEGER NOT NULL,
  IdTask INTEGER NOT NULL,
  PRIMARY KEY (IdStaff, IdTask),  -- Clave primaria compuesta
  FOREIGN KEY (IdStaff) REFERENCES Staff(IdStaff),  -- Clave foranea hacia Staff
  FOREIGN KEY (IdTask) REFERENCES Task(IdTask)  -- Clave foranea hacia Task
);
