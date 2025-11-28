CREATE DATABASE db_construindo_vidas;
USE db_construindo_vidas;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),            -- Ex.: Elétrica, Hidráulica, Ferramentas
    descricao VARCHAR(200)        -- Detalhes da categoria
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120),
    preco DECIMAL(10,2),
    estoque INT,
    marca VARCHAR(100),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Hidráulica', 'Produtos relacionados à rede de água'),
('Elétrica', 'Materiais elétricos e acessórios'),
('Ferramentas', 'Ferramentas manuais e elétricas'),
('Acabamento', 'Tintas, pisos e revestimentos'),
('Construção', 'Produtos estruturais e de base');

INSERT INTO tb_produtos (nome, preco, estoque, marca, categoria_id) VALUES
('Tubo PVC 50mm', 45.00, 40, 'AquaFlex', 1),
('Registro de Pressão', 120.00, 15, 'HidroMais', 1),
('Cabo Elétrico 2.5mm', 85.00, 60, 'ElectroPro', 2),
('Interruptor Simples', 18.00, 100, 'LumiLux', 2),
('Furadeira Impacto', 350.00, 10, 'PowerTools', 3),
('Chave de Fenda', 25.00, 80, 'ToolMaster', 3),
('Tinta Latex Branco 18L', 160.00, 20, 'Decora', 4),
('Saco de Cimento 50kg', 32.00, 70, 'Construmax', 5);

SELECT * FROM tb_produtos
WHERE preco > 100.00;

SELECT * FROM tb_produtos
WHERE preco BETWEEN 70.00 AND 150.00;

SELECT * FROM tb_produtos
WHERE nome LIKE '%C%';

SELECT * FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = 'Hidráulica';
