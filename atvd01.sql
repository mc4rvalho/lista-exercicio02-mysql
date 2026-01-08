# Criando o banco de dados.
CREATE DATABASE db_generation_game_online;

# Selecionar o banco de dados.
USE db_generation_game_online;

# Criação da Tabela tb_classes.
CREATE TABLE tb_classes(
    id BIGINT AUTO_INCREMENT PRIMARY KEY ,
    nome_classe VARCHAR(255) NOT NULL,
    descricao VARCHAR(255)
);

# Criação da Tabela tb_personagens com a Chave Estrangeira.
CREATE TABLE tb_personagens(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome_personagem VARCHAR(255) NOT NULL,
    poder_ataque INT,
    poder_defesa INT,
    nivel INT,
    classes_id BIGINT,
    FOREIGN KEY (classes_id) REFERENCES tb_classes(id)
);

# Inserção de dados na tabela tb_classes.
INSERT INTO tb_classes (nome_classe, descricao) VALUES 
("Guerreiro", "Guerreiro é uma classe combatente que se concentra na força física e armadura pesada para derrotar seus inimigos."),
("Duelista", "Duelista é uma classe que utiliza um conjunto único de estilos de lâmina dupla para tornar seus inimigos indefesos."),
("Mago", "Mago é uma classe de longo alcance que utiliza magia para atacar e se defender."),
("Arqueiro Arcano", "Arqueiro Arcano é capaz de se aperfeiçoar na força da magia para realizar danos a um alvo único a partir de uma longa distância."),
("Guardião Arcano", "Guardião Arcano é uma classe de armadura pesada que utiliza a força para se tornar invulnerável a danos."),
("Espadachim Arcano", "Espadachim Arcano utiliza magia e espada, ambos para golpear profundamente seus inimigos."),
("Gladiador", "Gladiador é uma classe de combate corpo-a-corpo poderosa que conta com o recurso de Fúria para causar dano de curto e longo alcance."),
("Atirador Arcano", "Atirador Arcano se especializa em ataques à distância e poderosos danos em Áreas de Efeito."),
("Magro Negro", "Mago Negro lida com a magia negra que pode tanto convocar as trevas quanto a leveza dos seres.");

# Inserção de dados na tabela tb_personagens.
INSERT INTO tb_personagens (nome_personagem, poder_ataque, poder_defesa, nivel, classes_id) VALUES 
("Conan", 3000, 1800, 150, 1),       
("AssassinX", 4000, 1500, 160, 2),     
("Gandalf", 2500, 900, 157, 3),     
("Bilbo", 2800, 1000, 159, 4),         
("KillerFromHell", 5000, 5200, 200, 5),        
("MyNameIs...", 3500, 1900, 188, 6),
("Gladiator9000", 4100, 1600, 144, 7),
("SniperBrasileiro", 3100, 1100, 185, 8),
("Vuduum", 3400, 900, 189, 9);

# Retorne todos(as) os personagens cujo poder de ataque seja maior do que 2000.
SELECT 
	p.nome_personagem,
    p.poder_ataque,
    p.nivel,
    p.classes_id,    
    c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classes_id = c.id
WHERE poder_ataque > 2000 
ORDER BY poder_ataque, nome_personagem ASC;

# Retorne todos(as) os personagens cujo poder de defesa esteja no intervalo 1000 e 2000.
SELECT 
	p.nome_personagem,
    p.poder_defesa,
    p.nivel,
    p.classes_id,
    c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classes_id = c.id
WHERE poder_defesa 
BETWEEN 1000 AND 2000 
ORDER BY poder_defesa, nome_personagem ASC;

# Busque todos(as) os(as) personagens que possuam a letra C no atributo nome.
SELECT 
	p.nome_personagem,
    p.poder_ataque,
    p.poder_defesa,
    p.nivel,
    p.classes_id,
    c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c 
ON p.classes_id = c.id
WHERE nome_personagem LIKE "%C%"
ORDER BY nome_personagem, nome_classe ASC;

# Una todos os dados da tabela tb_personagens com os dados da tabela tb_classes.
SELECT * 
FROM tb_personagens 
INNER JOIN tb_classes 
ON tb_personagens.classes_id = tb_classes.id;

# Una os dados da tabela tb_personagens com os dados da tabela tb_classes. 
# Onde traga apenas os personagens que pertençam a classe Arqueiro.
SELECT 
	p.nome_personagem,
    p.poder_ataque,
    p.poder_defesa,
    p.nivel,
    p.classes_id,
    c.nome_classe
FROM tb_personagens p 
INNER JOIN tb_classes c 
ON p.classes_id = c.id
WHERE c.nome_classe LIKE "%Arqueiro%";