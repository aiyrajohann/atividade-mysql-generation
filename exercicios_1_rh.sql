CREATE DATABASE rh_empresa;
USE rh_empresa;

CREATE TABLE colaboradores(
id INT AUTO_INCREMENT,
nome VARCHAR(100),
cargo VARCHAR(100),
salario DECIMAL (10,2),
departamento VARCHAR (50),
data_contratacao DATE,
PRIMARY KEY (id)
);

INSERT INTO colaboradores (nome,cargo,salario,departamento,data_contratacao) VALUES
('Ana Santos', 'Analista', 2500.00, 'Financeiro', '2021-05-10'),
('Carlos Lima', 'Assistente', 1800.00, 'RH', '2022-02-01'),
('João Pereira', 'Desenvolvedor', 3500.00, 'TI', '2020-11-20'),
('Marina Lopes', 'Designer', 1900.00, 'Marketing', '2022-07-15'),
('Felipe Rocha', 'Gerente', 5000.00, 'Operações', '2019-03-05');

SELECT * FROM colaboradores WHERE salario > 2000.00;

SELECT * FROM colaboradores WHERE salario < 2000.00;

SELECT * FROM colaboradores;

UPDATE colaboradores SET salario = 2000.00 WHERE id = 2;