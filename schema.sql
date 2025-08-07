-- Table Département
CREATE TABLE Département (
    Num_S INT PRIMARY KEY,
    Label VARCHAR(255) NOT NULL,
    Nom_du_manager VARCHAR(255)
);

-- Table Employé
CREATE TABLE Employé (
    Num_E INT PRIMARY KEY,
    Nom VARCHAR(255) NOT NULL,
    Position VARCHAR(255),
    Salaire DECIMAL(10, 2),
    Department_Num_S INT,
    FOREIGN KEY (Department_Num_S) REFERENCES Département(Num_S)
);

-- Table Projet
CREATE TABLE Projet (
    Num_P INT PRIMARY KEY,
    Titre VARCHAR(255) NOT NULL,
    Date_de_début DATE,
    Date_fin DATE,
    Department_Num_S INT,
    FOREIGN KEY (Department_Num_S) REFERENCES Département(Num_S)
);

--  Table Employé_Projet
CREATE TABLE Employé_Projet (
    Employé_Num_E INT,
    Projet_Num_P INT,
    Rôle VARCHAR(255),
    PRIMARY KEY (Employé_Num_E, Projet_Num_P),
    FOREIGN KEY (Employé_Num_E) REFERENCES Employé(Num_E),
    FOREIGN KEY (Projet_Num_P) REFERENCES Projet(Num_P)
);
