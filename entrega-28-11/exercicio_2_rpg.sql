CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),           -- Ex.: Arqueiro, Guerreiro, Mago
    descricao VARCHAR(200)      -- O que caracteriza essa classe
);

CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    poder_ataque INT,
    poder_defesa INT,
    nivel INT,
    classe_id BIGINT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome, descricao) VALUES
('Guerreiro', 'Especializado em força física e defesa'),
('Arqueiro', 'Especialista em ataques à distância'),
('Mago', 'Usuário de magia elemental'),
('Assassino', 'Ataques rápidos e críticos'),
('Cavaleiro', 'Equilíbrio entre ataque e defesa');

INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, classe_id) VALUES
('Caelus', 2500, 1800, 25, 1),
('Meredith', 1800, 1200, 20, 2),
('Cyrion', 3200, 900, 30, 3),
('Lancelot', 2100, 2000, 28, 5),
('Shadow', 2800, 1100, 26, 4),
('Clarice', 1500, 1600, 19, 2),
('Magnus', 3400, 1400, 32, 3),
('Cedric', 1900, 1700, 22, 1);

SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens
WHERE nome LIKE '%C%';

SELECT * FROM tb_personagens
INNER JOIN tb_classes
ON tb_personagens.classe_id = tb_classes.id;

SELECT * FROM tb_personagens
INNER JOIN tb_classes
ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome = 'Arqueiro';
