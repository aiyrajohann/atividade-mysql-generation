CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE produtos(
id INT AUTO_INCREMENT,
nome VARCHAR(100),
categoria VARCHAR (50),
preco DECIMAL (10,2),
estoque INT,
marca VARCHAR (100),
PRIMARY KEY (id)
);

SELECT * FROM produtos;

INSERT INTO produtos (nome, categoria, preco, estoque, marca) VALUES
('Notebook Pro', 'Eletrônicos', 3500.00, 10, 'TechMaster'),
('Mouse Gamer', 'Acessórios', 120.00, 50, 'Speed'),
('Cadeira Gamer', 'Móveis', 899.00, 5, 'ConfortPlus'),
('Smartphone X', 'Eletrônicos', 2500.00, 8, 'MobileTech'),
('Fone Bluetooth', 'Acessórios', 299.00, 30, 'SoundMax'),
('Monitor 24"', 'Eletrônicos', 650.00, 12, 'Visio'),
('Teclado Mecânico', 'Acessórios', 480.00, 20, 'KeyPro'),
('Mesa Escritório', 'Móveis', 450.00, 6, 'OfficePrime');

SELECT * FROM produtos WHERE preco > 500.00;

SELECT * FROM produtos WHERE preco < 500.00;

UPDATE produtos SET preco = 700.00 WHERE id = 7;