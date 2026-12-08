CREATE DATABASE IF NOT EXISTS careerlift_crm
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE careerlift_crm;

CREATE TABLE klijent (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    ime             VARCHAR(50)  NOT NULL,
    prezime         VARCHAR(50)  NOT NULL,
    email           VARCHAR(100) UNIQUE,
    telefon         VARCHAR(30),
    izvor           VARCHAR(50),
    napomena        TEXT,
    datum_kreiranja DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE industrija (
    id    INT AUTO_INCREMENT PRIMARY KEY,
    naziv VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE usluga (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    naziv   VARCHAR(100) NOT NULL UNIQUE,
    cena    DECIMAL(10,2) NOT NULL,
    aktivna BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE dokument (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    klijent_id      INT NOT NULL,
    industrija_id   INT,
    tip             ENUM('CV', 'LINKEDIN') NOT NULL,
    verzija         INT NOT NULL DEFAULT 1,
    putanja         VARCHAR(500) NOT NULL,
    napomena        TEXT,
    datum_kreiranja DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (klijent_id) REFERENCES klijent(id) ON DELETE CASCADE,
    FOREIGN KEY (industrija_id) REFERENCES industrija(id) ON DELETE SET NULL,
    UNIQUE (klijent_id, tip, verzija)
) ENGINE=InnoDB;

CREATE TABLE porudzbina (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    klijent_id      INT NOT NULL,
    usluga_id       INT NOT NULL,
    industrija_id   INT,
    cena            DECIMAL(10,2) NOT NULL,
    status          ENUM('NOVA', 'U_IZRADI', 'POSLATO', 'ZAVRSENO', 'OTKAZANO') NOT NULL DEFAULT 'NOVA',
    rok             DATE,
    napomena        TEXT,
    datum_kreiranja DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (klijent_id) REFERENCES klijent(id),
    FOREIGN KEY (usluga_id) REFERENCES usluga(id),
    FOREIGN KEY (industrija_id) REFERENCES industrija(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE trosak (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    kategorija ENUM('REKLAME', 'HOSTING', 'ALATI', 'OSTALO') NOT NULL,
    opis       VARCHAR(255),
    iznos      DECIMAL(10,2) NOT NULL,
    datum      DATE NOT NULL
) ENGINE=InnoDB;