DROP DATABASE IF EXISTS clinica_treino_db;
CREATE DATABASE clinica_treino_db;
USE clinica_treino_db;

-- Criando a tabela proprietarios
CREATE TABLE proprietarios (
id int AUTO_INCREMENT PRIMARY KEY,
nome varchar (100) NOT NULL
);

-- Criando a tabela animais
CREATE TABLE animais (
id int AUTO_INCREMENT PRIMARY KEY,
nome_animal varchar (100) NOT NULL ,
especie varchar (30) NOT NULL, 	
proprietario_id int, 
FOREIGN KEY (proprietario_id) REFERENCES proprietarios (id)
);

-- Inserindo dados
INSERT INTO proprietarios (nome) VALUES ('Carlos Silva'), ('Mariana Costa');
INSERT INTO animais (nome_animal, especie, proprietario_id) VALUES ('Bob', 'Cachorro', 1), ('Mel', 'Gato', 2), ('Thor', 'Cachorro', 1);

-- Visualizando 
SELECT * FROM animais;







