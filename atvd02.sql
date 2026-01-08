# Criando o banco de dados.
CREATE DATABASE db_pizzaria_legal;

# Selecionando o banco de dados.
 USE db_pizzaria_legal;
 
# Criando tabela tb_categorias
CREATE TABLE tb_categorias(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(255) NOT NULL,
    descricao VARCHAR(255)
); 
 
# Criando tabela tb_pizzas.
CREATE TABLE tb_pizzas(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome_pizza VARCHAR(255) NOT NULL,
    tamanho VARCHAR(255) NOT NULL,
    quantidade INT NOT NULL,
    preco DECIMAL(8,2),
    categorias_id BIGINT,
    FOREIGN KEY (categorias_id) REFERENCES tb_categorias(id)
);

# Inserção de dados na tabela tb_categorias.
INSERT INTO tb_categorias(tipo, descricao) VALUES
("Salgada", "Pizzas tradicionais com queijo e carnes"),
("Doce", "Pizzas de sobremesa com chocolate e frutas"),
("Vegetariana", "Sem carne, focada em vegetais"),
("Vegana", "Sem ingredientes de origem animal"),
("Premium", "Ingredientes importados e especiais");

# Inserção de dados na tabela tb_pizzas.
INSERT INTO tb_pizzas(nome_pizza, tamanho, quantidade, preco, categorias_id) VALUES
("Mussarela", "Grande", 100, 40.00, 1),
("Calabresa", "Grande", 100, 42.00, 1),
("Marguerita", "Grande", 80, 55.00, 1), 
("Brigadeiro", "Média", 50, 60.00, 2), 
("Romeu e Julieta", "Média", 40, 58.00, 2),
("Brócolis com Alho", "Grande", 30, 48.00, 3),
("Cogumelos Selvagens", "Gigante", 10, 110.00, 5), 
("Margherita Vegana", "Tamanho Família", 30, 79.00, 4),
("Moda da Casa", "Grande", 90, 75.00, 1);

# Retorne todas as pizzas cujo valor seja maior do que R$ 45,00.
SELECT 
	p.nome_pizza,
    p.tamanho,
    p.quantidade,
    p.preco,
    c.tipo
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE preco > 45.00
ORDER BY preco, nome_pizza;

# Retorne todas as pizzas cujo valor esteja no intervalo R$ 50,00 e R$ 100,00.
SELECT 
	p.nome_pizza,
    p.tamanho,
    p.quantidade,
    p.preco,
    c.tipo
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE preco
BETWEEN 50.00 AND 100.00
ORDER BY preco, nome_pizza;

# Busque todas as pizzas que possuam a letra M no atributo nome.
SELECT 
	p.nome_pizza,
    p.tamanho,
    p.quantidade,
    p.preco,
    c.tipo
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE nome_pizza 
LIKE "%M%"
ORDER BY nome_pizza;

# Una os dados da tabela tb_pizzas com os dados da tabela tb_categorias.
SELECT * 
FROM tb_pizzas 
INNER JOIN tb_categorias 
ON tb_pizzas.categorias_id = tb_categorias.id;

# Una os dados da tabela tb_pizzas com os dados da tabela tb_categorias, 
# Onde traga apenas as pizzas que pertençam a uma categoria específica ex: Pizzas Doces.
SELECT 
    p.nome_pizza,
    p.tamanho,
    p.quantidade,
    p.preco,
    c.tipo
FROM tb_pizzas p 
INNER JOIN tb_categorias c 
ON p.categorias_id = c.id
WHERE c.tipo = "Doce"
ORDER BY nome_pizza;
