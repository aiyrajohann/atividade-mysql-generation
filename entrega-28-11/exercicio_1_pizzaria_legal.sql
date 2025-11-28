CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50),            -- Ex.: salgada, doce, vegetariana...
    descricao VARCHAR(255)       -- Explicação da categoria
);

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    tamanho VARCHAR(20),        
    preco DECIMAL(10,2),
    ingredientes VARCHAR(255),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (tipo, descricao) VALUES
('Salgada', 'Pizzas tradicionais salgadas'),
('Doce', 'Pizzas feitas com recheios doces'),
('Vegetariana', 'Pizzas sem carne'),
('Premium', 'Sabores especiais e exclusivos'),
('Light', 'Pizzas com menos calorias');

INSERT INTO tb_pizzas (nome, tamanho, preco, ingredientes, categoria_id) VALUES
('Mussarela', 'Grande', 45.00, 'Mussarela, tomate, orégano', 1),
('Calabresa', 'Grande', 55.00, 'Calabresa, cebola, orégano', 1),
('Frango com Catupiry', 'Média', 60.00, 'Frango, catupiry, milho', 1),
('Brigadeiro', 'Média', 50.00, 'Chocolate, granulado', 2),
('Romeu e Julieta', 'Grande', 70.00, 'Goiabada, queijo', 2),
('Vegetariana Especial', 'Grande', 65.00, 'Legumes, queijo, molho especial', 3),
('Quatro Queijos Premium', 'Grande', 90.00, '4 tipos de queijo selecionados', 4),
('Margherita Light', 'Média', 40.00, 'Tomate, manjericão, queijo light', 5);

SELECT * FROM tb_pizzas
WHERE preco > 45.00;

SELECT * FROM tb_pizzas
WHERE preco BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

SELECT * FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT * FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.tipo = 'Doce';
