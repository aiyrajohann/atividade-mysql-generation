CREATE DATABASE escola;
USE escola;

CREATE TABLE estudantes (
    id INT AUTO_INCREMENT,
    nome VARCHAR(100),
    idade INT,
    turma VARCHAR(10),
    nota_final DECIMAL(3,1),
    turno VARCHAR(20),
    PRIMARY KEY (id)
);

SELECT * FROM estudantes;

INSERT INTO estudantes (nome, idade, turma, nota_final, turno) VALUES
('Amanda Ferreira', 16, '1A', 8.5, 'Manhã'),
('Bruno Silva', 15, '1B', 6.0, 'Tarde'),
('Carla Mendes', 17, '2A', 7.8, 'Manhã'),
('Diego Souza', 16, '1C', 5.5, 'Noite'),
('Elisa Martins', 14, '1A', 9.0, 'Manhã'),
('Fernando Lima', 17, '2B', 4.0, 'Tarde'),
('Gabriela Rocha', 16, '2A', 7.2, 'Noite'),
('Hugo Santos', 15, '1B', 8.0, 'Tarde');

SELECT * FROM estudantes WHERE nota_final > 7.0;

SELECT * FROM estudantes WHERE nota_final < 7.0;

UPDATE estudantes SET nota_final = 7.5 WHERE id = 2;
