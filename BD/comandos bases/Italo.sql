 /*
   EXERCÍCIO DML - INSERT, UPDATE, SELECT
   Aluno: Italo Rodrigues de Aquino 1 °AI
*/

-- CRIAÇÃO DA BASE E DAS TABELAS
CREATE DATABASE clube_livro;
GO

USE clube_livro;
GO

CREATE TABLE LEITOR (
    id_leitor      INT           NOT NULL PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    email          VARCHAR(100) NOT NULL,
    data_cadastro  DATE          NOT NULL,
    status         VARCHAR(10)  NOT NULL
        CHECK (status IN ('ativo', 'inativo'))
);

CREATE TABLE LIVRO (
    id_livro        INT           NOT NULL PRIMARY KEY,
    titulo          VARCHAR(150) NOT NULL,
    autor           VARCHAR(100) NOT NULL,
    genero          VARCHAR(50)  NOT NULL,
    ano_publicacao  INT           NOT NULL
);

CREATE TABLE ENCONTRO (
    id_encontro    INT           NOT NULL PRIMARY KEY,
    id_leitor      INT           NOT NULL,
    id_livro       INT           NOT NULL,
    data_encontro  DATE          NOT NULL,
    local          VARCHAR(100) NOT NULL,
    status         VARCHAR(10)  NOT NULL
        CHECK (status IN ('agendado', 'realizado', 'cancelado')),
    CONSTRAINT fk_encontro_leitor FOREIGN KEY (id_leitor) REFERENCES LEITOR (id_leitor),
    CONSTRAINT fk_encontro_livro  FOREIGN KEY (id_livro)  REFERENCES LIVRO  (id_livro)
);

-- DADOS INICIAIS
INSERT INTO LEITOR (id_leitor, nome, email, data_cadastro, status) VALUES
    (1, N'Ana Martins',   'ana@email.com',     '2026-01-10', 'ativo'),
    (2, N'Bruno Lima',    'bruno@email.com',   '2026-02-15', 'ativo'),
    (3, N'Carla Souza',   'carla@email.com',   '2026-03-05', 'ativo'),
    (4, N'Daniel Alves',  'daniel@email.com',  '2026-04-20', 'inativo'),
    (5, N'Eduarda Costa', 'eduarda@email.com', '2026-05-12', 'ativo');

INSERT INTO LIVRO (id_livro, titulo, autor, genero, ano_publicacao) VALUES
    (101, N'Dom Casmurro',      N'Machado de Assis',   N'Romance',     1899),
    (102, N'O Cortiço',         N'Aluísio Azevedo',    N'Naturalismo', 1890),
    (103, N'Capitães da Areia', N'Jorge Amado',        N'Romance',     1937),
    (104, N'A Hora da Estrela', N'Clarice Lispector',  N'Drama',       1977),
    (105, N'O Hobbit',          N'J. R. R. Tolkien',   N'Fantasia',    1937);

INSERT INTO ENCONTRO (id_encontro, id_leitor, id_livro, data_encontro, local, status) VALUES
    (1001, 1, 101, '2026-11-05', N'Biblioteca Central', 'agendado'),
    (1002, 2, 102, '2026-11-10', N'Sala de Leitura',    'agendado'),
    (1003, 3, 103, '2026-10-15', N'Biblioteca Central', 'realizado'),
    (1004, 1, 104, '2026-11-20', N'Sala de Leitura',    'agendado'),
    (1005, 5, 105, '2026-10-18', N'Centro Cultural',    'realizado');

--EXERCÍCIOS DE INSERT / UPDATE
-- 1) Cadastrar dois novos leitores
INSERT INTO LEITOR (id_leitor, nome, email, data_cadastro, status) VALUES
    (6, N'Fernanda Ribeiro', 'fernanda@email.com', '2026-06-20', 'ativo'),
    (7, N'Gabriel Santos',   'gabriel@email.com',  '2026-06-25', 'ativo');

-- 2) Cadastrar três livros em um único comando
INSERT INTO LIVRO (id_livro, titulo, autor, genero, ano_publicacao) VALUES
    (106, N'1984',                  N'George Orwell',               N'Ficção distópica', 1949),
    (107, N'A Revolução dos Bichos', N'George Orwell',              N'Sátira',           1945),
    (108, N'O Pequeno Príncipe',    N'Antoine de Saint-Exupéry',    N'Fantasia',         1943);

-- 3) Atualizar o e-mail da leitora Ana Martins (id 1)
UPDATE LEITOR
SET    email = 'ana.martins@email.com'
WHERE  id_leitor = 1;

-- 4) Corrigir o gênero de O Hobbit (id 105)
UPDATE LIVRO
SET    genero = N'Fantasia épica'
WHERE  id_livro = 105;

-- 5) Reagendar o encontro 1002 (data e local no mesmo comando)
UPDATE ENCONTRO
SET    data_encontro = '2026-11-18',
       local         = N'Auditório Municipal'
WHERE  id_encontro = 1002;

-- 6) Encontro 1001 concluído
UPDATE ENCONTRO
SET    status = 'realizado'
WHERE  id_encontro = 1001;

-- 7) Cadastrar dois novos encontros
INSERT INTO ENCONTRO (id_encontro, id_leitor, id_livro, data_encontro, local, status) VALUES
    (1006, 7, 106, '2026-11-25', N'Biblioteca Central', 'agendado'),
    (1007, 6, 108, '2026-11-28', N'Centro Cultural',    'agendado');

-- 8) Inativar leitores que ingressaram antes de 01/03/2026
UPDATE LEITOR
SET    status = 'inativo'
WHERE  data_cadastro < '2026-03-01';

-- 9) Corrigir o nome do autor Tolkien em todos os livros dele
UPDATE LIVRO
SET    autor = N'John Ronald Reuel Tolkien'
WHERE  autor = N'J. R. R. Tolkien';

-- 10) Encontro 1004: responsável passa de Ana (1) para Carla (3)
UPDATE ENCONTRO
SET    id_leitor = 3
WHERE  id_encontro = 1004;

-- 11) Padronizar gênero dos livros publicados antes de 1900
UPDATE LIVRO
SET    genero = N'Literatura clássica'
WHERE  ano_publicacao < 1900;

-- 12) Encontros agendados na Sala de Leitura -> Auditório Municipal
UPDATE ENCONTRO
SET    local = N'Auditório Municipal'
WHERE  status = 'agendado'
  AND  local  = N'Sala de Leitura';

-- 13) Encontro 1008 (leitor 4, livro 107)
/* EXPLICAÇÃO: a inserção é VÁLIDA. A chave estrangeira exige apenas que
   o id_leitor e o id_livro informados EXISTAM nas tabelas de origem.
   O leitor 4 (Daniel Alves) existe em LEITOR (mesmo estando inativo, o
   status não é verificado pela FK) e o livro 107
   foi cadastrado no exercício 2. Portanto, a integridade referencial é
   respeitada. (Regra de negócio sobre leitor inativo seria outra
   validação, não da FK.) */
INSERT INTO ENCONTRO (id_encontro, id_leitor, id_livro, data_encontro, local, status)
VALUES (1008, 4, 107, '2026-12-05', N'Biblioteca Central', 'agendado');

-- 14) Biblioteca Central -> Centro Cultural (3 condições simultâneas)
UPDATE ENCONTRO
SET    local = N'Centro Cultural'
WHERE  local  = N'Biblioteca Central'
  AND  status = 'agendado'
  AND  data_encontro < '2026-12-01';

-- 15) Análise dos comandos do aluno
/*
   a) O INSERT tenta usar id_leitor = 99, que NÃO existe na tabela LEITOR.
      Isso viola a chave estrangeira (FK) e o SQL Server retorna erro
      (conflito com a restrição FOREIGN KEY), cancelando a inserção.

   b) O UPDATE não possui cláusula WHERE, então altera o status de TODOS
      os leitores para 'inativo', e não apenas de um leitor específico.

   c) Comandos corrigidos:
     1) Encontro válido com leitor existente (leitor 3, livro 106)
     INSERT INTO ENCONTRO (id_encontro, id_leitor, id_livro, data_encontro, local, status)
     VALUES (1009, 3, 106, '2026-12-10', N'Biblioteca Central', 'agendado');

     2)Inativar somente o leitor de ID 5
     UPDATE LEITOR
     SET    status = 'inativo'
     WHERE  id_leitor = 5;

   d) A chave estrangeira garante a integridade referencial: impede que
      um encontro seja ligado a um leitor ou livro inexistente. A cláusula
      WHERE restringe quais linhas são afetadas pelo UPDATE (ou DELETE),
      evitando alterações em todos os registros da tabela.
*/

--EXERCÍCIOS DE CONSULTA (SELECT)
-- 1) Todos os leitores
SELECT * FROM LEITOR;

-- 2) Livros do gênero Romance
SELECT titulo, autor, ano_publicacao
FROM   LIVRO
WHERE  genero = N'Romance';

-- 3) Leitores ativos
SELECT nome, email, status
FROM   LEITOR
WHERE  status = 'ativo';

-- 4) Livros publicados após 1900 (mais recentes primeiro)
SELECT titulo, autor, ano_publicacao
FROM   LIVRO
WHERE  ano_publicacao > 1900
ORDER BY ano_publicacao DESC;

-- 5) Encontros realizados (data crescente)
SELECT id_encontro, data_encontro, local, status
FROM   ENCONTRO
WHERE  status = 'realizado'
ORDER BY data_encontro ASC;

-- 6) Leitores cadastrados a partir de 01/03/2026 (mais recente primeiro)
SELECT nome, data_cadastro
FROM   LEITOR
WHERE  data_cadastro >= '2026-03-01'
ORDER BY data_cadastro DESC;

-- 7) Livros de George Orwell (ano crescente)
SELECT titulo, genero, ano_publicacao
FROM   LIVRO
WHERE  autor = N'George Orwell'
ORDER BY ano_publicacao ASC;

-- 8) Encontros agendados na Biblioteca Central (mais próximo primeiro)
SELECT id_encontro, id_leitor, id_livro, data_encontro, local
FROM   ENCONTRO
WHERE  status = 'agendado'
  AND  local  = N'Biblioteca Central'
ORDER BY data_encontro ASC;

-- 9) Livros publicados entre 1930 e 1980 (mais antigo primeiro)
SELECT titulo, autor, ano_publicacao
FROM   LIVRO
WHERE  ano_publicacao BETWEEN 1930 AND 1980
ORDER BY ano_publicacao ASC;

-- 10) Encontros com múltiplas condições (data decrescente)
SELECT id_encontro, id_leitor, id_livro, data_encontro, local, status
FROM   ENCONTRO
WHERE  status = 'agendado'
  AND  data_encontro >= '2026-11-10'
  AND  local IN (N'Sala de Leitura', N'Biblioteca Central')
ORDER BY data_encontro DESC;