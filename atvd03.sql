# Criando banco de dados.
CREATE DATABASE db_farmacia_bem_estar;

# Selecionando o banco de dados.
USE db_farmacia_bem_estar;

# Criando tabela de categorias.
CREATE TABLE tb_categorias(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(255),
    descricao VARCHAR(255)
);

# Criando tabela de produtos.
CREATE TABLE tb_produtos(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome_remedio VARCHAR(255) NOT NULL,
    quantidade INT NOT NULL,
    dt_validade DATE NOT NULL,
    preco DECIMAL(10,2),
    categorias_id BIGINT,
    FOREIGN KEY (categorias_id) REFERENCES tb_categorias(id)
);

# Inserção na tabela tb_categorias.
INSERT INTO tb_categorias (tipo, descricao) VALUES 
("Medicamentos", "Remédios alopáticos e genéricos"),
("Cosméticos", "Produtos de beleza e estética"),
("Higiene Pessoal", "Sabonetes, shampoos e cuidados diários"),
("Suplementos", "Vitaminas e suplementos alimentares"),
("Infantil", "Fraldas, lenços e cuidados para o bebê");

# Inserção na tabela tb_produtos.
INSERT INTO tb_produtos (nome_remedio, preco, quantidade, dt_validade, categorias_id) VALUES
("Dipirona Sódica 500mg", 5.90, 100, "2025-12-31", 1),
("Shampoo Anticaspa", 22.50, 30, "2026-06-15", 3),
("Whey Protein 900g", 22.50, 15, "2026-08-20", 4),
("Fralda Confort G", 51.90, 50, "2027-01-10", 5),
("Batom Matte Vermelho", 29.90, 20, "2026-03-01", 2),
("Paracetamol 750mg", 8.50, 80, "2025-11-30", 1),
("Sabonete Líquido Facial", 35.00, 25, "2026-09-10", 2),
("Vitamina C Efervescente", 15.90, 60, "2025-10-05", 4);

# Retorne todos(as) o(a)s produtos cujo valor seja maior do que R$ 50,00.
SELECT
	p.nome_remedio,
    p.preco,
    p.quantidade,
    p.dt_validade,
    c.tipo
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE preco > 50
ORDER BY preco, nome_remedio;

# Retorne todos(as) o(a)s produtos cujo valor esteja no intervalo R$ 5,00 e R$ 60,00.
SELECT
	p.nome_remedio,
    p.preco,
    p.quantidade,
    p.dt_validade,
    c.tipo
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE preco
BETWEEN 5.00 AND 60.00
ORDER BY preco, nome_remedio ASC;

# Retorne todos(as) o(a)s produtos que possuam a letra C no atributo nome.
SELECT
	p.nome_remedio,
    p.preco,
    p.quantidade,
    p.dt_validade,
    c.tipo
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE nome_remedio
LIKE "%C%"
ORDER BY preco, nome_remedio ASC;

# Una os dados da tabela tb_produtos com os dados da tabela tb_categorias.
SELECT * 
FROM tb_produtos 
INNER JOIN tb_categorias 
ON tb_produtos.categorias_id = tb_categorias.id;

# Una os dados da tabela tb_pizzas com os dados da tabela tb_categorias, 
# Onde traga apenas as pizzas que pertençam a uma categoria específica ex: Pizzas Doces.
SELECT 
    p.nome_remedio,
    p.preco,
    p.quantidade,
    p.dt_validade,
    c.tipo
FROM tb_produtos p 
INNER JOIN tb_categorias c 
ON p.categorias_id = c.id
WHERE c.tipo = "Medicamentos"
ORDER BY nome_remedio;