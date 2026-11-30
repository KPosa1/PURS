DROP DATABASE IF EXISTS tvzvjezba;
CREATE DATABASE tvzvjezba;
USE tvzvjezba;

CREATE TABLE temperatura (
    id INT PRIMARY KEY AUTO_INCREMENT,
    datum DATETIME NOT NULL,
    vrijednost INT
);

INSERT INTO temperatura (datum, vrijednost) VALUES
	('2023-09-10 10:23:45', 23),
    ('2023-10-26 17:52:13', 20),
    ('2023-11-25 12:06:56', 22),
    ('2023-11-29 16:15:14', 18);
    
CREATE TABLE ovlasti(
	id INT PRIMARY KEY AUTO_INCREMENT,
    naziv VARCHAR(100) NOT NULL,
    );
    
INSERT INTO ovlasti(naziv)VALUES
	('Administrator'),
	('Korisnik');
    
CREATE TABLE korisnik(
	id INT PRIMARY KEY AUTO_INCREMENT,
    ime CHAR(50),
    prezime CHAR(50),
    username VARCHAR(50),
    password VARCHAR(50),
	FOREIGN KEY (id_ovlasti) REFERENCES ovlasti(id) ON UPDATE CASCADE ON DELETE SET NULL
	);
INSERT INTO korisnik (ime, prezime, username, password, id_ovlasti) VALUES
	('Milena', 'Grgić', 'mgrgic', 'lozinka', 2),
    ('Jelena', 'Buršić', 'jbursic', 'password', 2),
    ('Dejan', 'Resman', 'dresman', 'J4s4m4dm1n', 1),
    ('Ivan', 'Horvat', 'ihorvat', 'M4st3rC0ntr0l', 1),
    ('Marko', 'Milić', 'mmilic', 'mmilic04', 2),
    ('Sandra', 'Mladenić', 'smladenic', 'tetris', 1);
    
CREATE TABLE korisnicke_temperature (
	id_korisnika INT NOT NULL,
    id_temperature INT NOT NULL,
    FOREIGN KEY (id_korisnika) REFERENCES korisnik(id) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_temperature) REFERENCES temperatura(id) ON UPDATE CASCADE ON DELETE CASCADE,
    PRIMARY KEY (id_korisnika, id_temperature)
);
INSERT INTO korisnicke_temperature (id_korisnika, id_temperature) VALUES 
    (1, 1),
    (2, 2),
    (3, 1),
    (1, 2),
    (2, 2),
    (1, 3);
    