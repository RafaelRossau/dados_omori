CREATE DATABASE DataOmori;
USE DataOmori;

CREATE TABLE Personagens(
ID_personagens INT auto_increment PRIMARY KEY,
nome VARCHAR(50),
vida CHAR(1),
suco CHAR(1),
ataque CHAR(1),
defesa CHAR(1),
velocidade CHAR(1),
sorte CHAR(1),
aniversario DATE,
FK_habilidades INT,
FOREIGN KEY (FK_habilidades) REFERENCES Habilidades(ID_habilidades),
FK_Comidas INT,
FOREIGN KEY (FK_Comidas) REFERENCES Comidas(ID_comidas),
FK_Armamento INT,
FOREIGN KEY (FK_Armamento) REFERENCES Armamento(ID_Armamento)
);
CREATE TABLE Habilidades(
ID_habilidades INT auto_increment PRIMARY KEY,
nome VARCHAR(50) NOT NULL,
descricao VARCHAR(50) NOT NULL,
fonte VARCHAR(50) NOT NULL
);
CREATE TABLE Comidas(
ID_comidas INT auto_increment PRIMARY KEY,
nome VARCHAR(50) NOT NULL,
descricao VARCHAR(50) NOT NULL,
vida_recuperada INT,
suco_recuperado INT,
preco INT
);
CREATE TABLE Armamento(
ID_Armamento INT auto_increment PRIMARY KEY,
nome VARCHAR(50) NOT NULL,
descricao VARCHAR(50) NOT NULL,
vida_extra int,
suco_extra int,
ataque_extra int,
defesa_extra int,
velocidade_extra int,
sorte_extra int,
chance_hit_extra int
);

-- 1️⃣ Inserir dados na tabela Habilidades
INSERT INTO Habilidades (nome, descricao, fonte) VALUES
('Sad Poem', 'Faz o inimigo ficar triste', 'OMORI'),
('Pep Talk', 'Faz o aliado ficar feliz', 'AUBREY'),
('Guard', 'Reduz o dano recebido', 'KEL'),
('Cook', 'Cura um aliado com um pouco de vida', 'HERO');

-- 2️⃣ Inserir dados na tabela Comidas
INSERT INTO Comidas (nome, descricao, vida_recuperada, suco_recuperado, preco) VALUES
('Bread', 'Um pão simples e nutritivo', 15, 0, 10),
('Orange Juice', 'Recupera suco (mana)', 0, 20, 15),
('Chicken Nugget', 'Um petisco delicioso', 30, 0, 25),
('Melon Smoothie', 'Recupera vida e suco', 25, 25, 30);

-- 3️⃣ Inserir dados na tabela Armamento
INSERT INTO Armamento (nome, descricao, vida_extra, suco_extra, ataque_extra, defesa_extra, velocidade_extra, sorte_extra, chance_hit_extra) VALUES
('Knife', 'Uma faca afiada e perigosa', 0, 0, 10, 0, 0, 0, 5),
('Bat', 'Um bastão de beisebol firme', 10, 0, 8, 2, 0, 0, 0),
('Yo-yo', 'Uma arma leve e ágil', 0, 5, 5, 0, 5, 2, 10),
('Spatula', 'Utensílio de cozinha versátil', 5, 10, 4, 3, 0, 1, 0);

-- 4️⃣ Inserir dados na tabela Personagens
INSERT INTO Personagens (nome, vida, suco, ataque, defesa, velocidade, sorte, aniversario, FK_habilidades, FK_Comidas, FK_Armamento) VALUES
('Omori', 'A', 'B', 'C', 'B', 'C', 'C', '2000-04-20', 1, 1, 1),
('Aubrey', 'B', 'B', 'B', 'B', 'C', 'B', '2000-05-23', 2, 2, 2),
('Kel', 'B', 'B', 'C', 'C', 'A', 'B', '2000-07-15', 3, 3, 3),
('Hero', 'A', 'A', 'B', 'A', 'B', 'A', '1999-12-10', 4, 4, 4);

SELECT * FROM Personagens;


