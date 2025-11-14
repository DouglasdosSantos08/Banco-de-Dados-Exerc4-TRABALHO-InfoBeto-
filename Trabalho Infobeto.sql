-- Criando o banco de dados
CREATE DATABASE infobeto
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

USE infobeto;

-- Tabela 1: Clientes
CREATE TABLE clientes (
    id INT NOT NULL AUTO_INCREMENT,
    nome_completo VARCHAR(50),
    telefone VARCHAR(20),
    PRIMARY KEY (id)
) DEFAULT CHARSET=utf8mb4;


DESC clientes;
SELECT * FROM clientes;


INSERT INTO clientes VALUES
(DEFAULT, ' joao silva', 99887766),
(DEFAULT, 'Maria (vizinha)', 88776655),
(DEFAULT, 'PEDRO SOUZA', 77665544),
(DEFAULT, 'Joao Silva', 99887766), -- ID duplicado, nome diferente?
(DEFAULT, 'Ana C.', NULL); -- Telefone nulo




-- Adicionando o Paulo 
update clientes
set nome_completo = 'Paulo'
Where id = '4';

update clientes
set telefone = NULL
where id = '4';

-- Melhorando a escrita 
UPDATE clientes
SET nome_completo = 'João SIlva'
WHERE id = '1';

UPDATE clientes
SET nome_completo = 'Maria'
WHERE id = '2';

UPDATE clientes
SET nome_completo = 'Pedro Souza'
WHERE id = '3';


-- Caso queira limpar a tabela
DROP TABLE clientes;
drop table servicos;

-- Deletando registros totalmente nulos
DELETE FROM clientes
WHERE nome_completo IS NULL
  AND telefone IS NULL;


-- Tabela 2: Servicos
CREATE TABLE Servicos(
    id INT NOT NULL AUTO_INCREMENT,
    Nome VARCHAR(50), 
    equipamento VARCHAR(50),
    defeito_relatado VARCHAR(50),
    data_entrada DATE, -- Salvo como texto
    valor_servico DECIMAL(5,2), -- Beto colocou "R$" junto
    PRIMARY KEY (id)
) DEFAULT CHARSET=utf8mb4;


SELECT * FROM Servicos;

-- Inserindo os dados originais na tabela Servicos
INSERT INTO servicos VALUES
(DEFAULT, 'JOAO', 'Notbook Dell', 'nao liga', '2024-10-05', 150.00),
(DEFAULT, 'maria', 'Celular Sansung', 'Tela quebrada', '2024-10-06', 300.00),
(DEFAULT, 'PEDRO', 'PC Gamer', 'fonte keimada', '2024-10-06', 100.00),
(DEFAULT, 'JOAO', 'Notbook Dell', 'formatar', '2024-10-07', 120.00),
(DEFAULT, 'paulo', 'Tablet', 'nao carrega', '2024-10-08', NULL);

-- Atualizando os dados para corrigir as escritas // juntando o joão com a outra coluna dele
UPDATE Servicos
SET Nome = 'João', equipamento = 'Notebook Dell', defeito_relatado = 'Não Liga e precisa formatar', valor_servico = '270.00'
WHERE id = 1;

UPDATE Servicos
SET Nome = 'Maria', equipamento = 'Celular Samsung', defeito_relatado = 'Queimado'
WHERE id = 2;

UPDATE Servicos
SET Nome = 'Pedro', equipamento = 'Pc Gamer', defeito_relatado = 'Fonte Queimada'
WHERE id = 3;

-- trocando o Paulo para posição 4
delete from servicos
where id = '4';

UPDATE Servicos 
SET Nome = 'Paulo', equipamento = 'Tablet', defeito_relatado = 'Não Carrega'
WHERE id = 5;

UPDATE servicos
SET id = 4
WHERE id = 5;



