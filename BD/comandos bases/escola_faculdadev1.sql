/* ============================================================================
   BANCO DE DADOS: Escola_Faculdade
   Gerado a partir de: Dicionario_mrl_Escola_Faculdade.xlsx
                        (aba "mlr" + aba "dicionario")
   Destino: Microsoft SQL Server / Azure SQL Database

   Ordem de execução: PARTE 1 -> PARTE 2 -> PARTE 3 (respeita dependências
   de chave estrangeira). A PARTE 0 é opcional, só para resetar durante o
   desenvolvimento.
   ============================================================================ */


-- ============================================================================
-- PARTE 0 (OPCIONAL) — Resetar tudo durante o desenvolvimento
-- Descomente e rode se precisar apagar e recriar as tabelas do zero.
-- Ordem inversa da criação, para não esbarrar em chave estrangeira.
-- ============================================================================

DROP TABLE IF EXISTS disc_hist;
DROP TABLE IF EXISTS historico;
DROP TABLE IF EXISTS aluno_disc;
DROP TABLE IF EXISTS curso_disciplina;
DROP TABLE IF EXISTS prof_disciplina;
DROP TABLE IF EXISTS Aluno;
DROP TABLE IF EXISTS Turma;
DROP TABLE IF EXISTS Curso;
DROP TABLE IF EXISTS Professor;
DROP TABLE IF EXISTS Disciplina;
DROP TABLE IF EXISTS Departamento;
GO



-- ============================================================================
-- PARTE 1 — CRIAÇÃO DO BANCO
-- Rode conectado ao banco "master" do seu servidor lógico do Azure SQL
-- (ou crie o banco pelo Portal/CLI do Azure, se preferir).
-- ============================================================================

CREATE DATABASE Escola_Faculdade
COLLATE Latin1_General_CI_AI;  -- acentuação/ordenação corretas em PT-BR
GO

/*
   ATENÇÃO — Azure SQL Database:
   Diferente do SQL Server local, no Azure SQL Database cada banco é um
   "endpoint" separado — não dá para trocar de banco com USE dentro da
   mesma conexão. Depois de rodar o CREATE DATABASE acima:
     1) encerre essa conexão/query;
     2) conecte de novo apontando direto para "Escola_Faculdade"
        (troque o banco no combo de conexão da SSMS/Azure Data Studio,
        ou o parâmetro Database=/Initial Catalog= na connection string);
     3) rode a PARTE 2 e a PARTE 3 já conectado nesse banco.
   Se em vez disso você estiver usando SQL Server local ou uma Azure SQL
   Managed Instance, o USE abaixo funciona normalmente.
*/
-- USE Escola_Faculdade;
-- GO


-- ============================================================================
-- PARTE 2 — CRIAÇÃO DAS TABELAS
-- Execute já conectado ao banco Escola_Faculdade.
-- ============================================================================

-- Tabela: Departamento
-- Armazenara as informações do departamento
USE Escola_f
CREATE TABLE Departamento (
    cod_dep     INT         NOT NULL,   -- codigo do Departamento
    nome_dep    VARCHAR(30) NULL,       -- Nome do Departamento
    CONSTRAINT PK_Departamento PRIMARY KEY (cod_dep)
);
GO

-- Tabela: Disciplina
-- Armazenara as informações das disciplinas
CREATE TABLE Disciplina (
    cod_disciplina  INT         NOT NULL,   -- Codigo de disciplina
    num_alunos      INT         NOT NULL,   -- Quantidade de alunos
    descricao       VARCHAR(30) NULL,       -- Descrição da disciplina
    nome            VARCHAR(30) NOT NULL,   -- nome da disciplina
    cod_dep         INT         NOT NULL,   -- Codigo de departamento (FK)
    carga_horaria   INT         NOT NULL,   -- carga horária da disciplina
    CONSTRAINT PK_Disciplina PRIMARY KEY (cod_disciplina)
);
GO

-- Tabela: Professor
-- Armazenara as informações dos professores
CREATE TABLE Professor (
    cod_professor  INT         NOT NULL,   -- Codigo do Professor
    status         CHAR(1)     NOT NULL,   -- Status do professor
    nome_p         VARCHAR(15) NOT NULL,   -- Nome do professor
    sobrenome      VARCHAR(30) NOT NULL,   -- sobrenome do professor
    cod_dep        INT         NOT NULL,   -- Codigo de departamento (FK)
    CONSTRAINT PK_Professor PRIMARY KEY (cod_professor)
);
GO

-- Tabela: Curso
-- Armazenara as informações dos cursos
CREATE TABLE Curso (
    cod_curso  INT         NOT NULL,   -- Codigo do curso
    nome       VARCHAR(30) NOT NULL,   -- nome do curso
    cod_dep    INT         NOT NULL,   -- Codigo de departamento (FK)
    CONSTRAINT PK_Curso PRIMARY KEY (cod_curso)
);
GO

-- Tabela: Turma
-- Armazenara as informações das turmas
CREATE TABLE Turma (
    cod_turma    INT  NOT NULL,   -- Codigo de turma
    num_alunos   INT  NOT NULL,   -- Quantidade de alunos
    cod_curso    INT  NOT NULL,   -- Codigo do curso (FK)
    periodo      INT  NOT NULL,   -- Periodo da turma
    data_inicio  DATE NOT NULL,   -- Data de inicio do curso
    data_fim     DATE NOT NULL,   -- data do fim do curso
    CONSTRAINT PK_Turma PRIMARY KEY (cod_turma)
);
GO

-- Tabela: Aluno
-- Armazenara as informações do Aluno
CREATE TABLE Aluno (
    RA               INT         NOT NULL,   -- Registro do aluno
    cod_turma        INT         NOT NULL,   -- Codigo de turma (FK)
    nome_aluno       VARCHAR(15) NOT NULL,   -- Nome do Aluno
    cod_curso        INT         NOT NULL,   -- Codigo do curso (FK)
    sobrenome_aluno  VARCHAR(30) NOT NULL,   -- Sobrenome do aluno
    endereco         VARCHAR(80) NOT NULL,   -- Endereço do aluno
    sexo             CHAR(1)     NULL,       -- Genero do aluno
    filiacao         VARCHAR(60) NULL,       -- Pais do aluno
    contato          VARCHAR(14) NOT NULL,   -- Contatos do aluno
    cpf              CHAR(11)    NOT NULL,   -- CPF do aluno
    telefone         VARCHAR(15) NOT NULL,   -- telefone do aluno
    CONSTRAINT PK_Aluno PRIMARY KEY (RA)
);
GO

-- Tabela: prof_disciplina  (N:N entre Professor e Disciplina)
-- Armazenara as informações da relaçao entre professor e disciplina
CREATE TABLE prof_disciplina (
    cod_professor   INT NOT NULL,   -- Codigo do professor (FK)
    cod_disciplina  INT NOT NULL,   -- Codigo de disciplina (FK)
    CONSTRAINT PK_prof_disciplina PRIMARY KEY (cod_professor, cod_disciplina)
);
GO

-- Tabela: curso_disciplina  (N:N entre Curso e Disciplina)
-- Armazena informações da disciplina e seu curso
CREATE TABLE curso_disciplina (
    cod_curso       INT NOT NULL,   -- Codigo do curso (FK)
    cod_disciplina  INT NOT NULL,   -- Codigo de disciplina (FK)
    carga_horaria   INT NOT NULL,   -- carga horária da disciplina (nesse curso)
    CONSTRAINT PK_curso_disciplina PRIMARY KEY (cod_curso, cod_disciplina)
);
GO

-- Tabela: aluno_disc  (N:N entre Aluno e Disciplina)
-- Armazenara as informações do aluno disciplina
CREATE TABLE aluno_disc (
    RA              INT NOT NULL,   -- Registro do aluno (FK)
    cod_disciplina  INT NOT NULL,   -- Codigo de disciplina (FK)
    CONSTRAINT PK_aluno_disc PRIMARY KEY (RA, cod_disciplina)
);
GO

-- Tabela: historico
-- Armazena informações do histórico do aluno
CREATE TABLE historico (
    cod_hist       INT  NOT NULL,   -- Codigo do histórico
    periodo_reali  DATE NOT NULL,   -- Periodo onde foi realizado
    RA             INT  NOT NULL,   -- Registro do aluno (FK)
    CONSTRAINT PK_historico PRIMARY KEY (cod_hist)
);
GO

-- Tabela: disc_hist  (N:N entre historico e Disciplina)
-- Faz o relacionamento entre disciplina e histórico
CREATE TABLE disc_hist (
    cod_hist        INT NOT NULL,   -- Codigo do histórico (FK)
    cod_disciplina  INT NOT NULL,   -- Codigo de disciplina (FK)
    nota            INT NOT NULL,   -- Nota da disciplina
    frequencia      INT NOT NULL,   -- Frequencia na disciplina
    CONSTRAINT PK_disc_hist PRIMARY KEY (cod_hist, cod_disciplina)
);
GO


-- ============================================================================
-- PARTE 3 — CHAVES ESTRANGEIRAS (relacionamentos do MLR)
-- ============================================================================

ALTER TABLE Disciplina
    ADD CONSTRAINT FK_Disciplina_Departamento
    FOREIGN KEY (cod_dep) REFERENCES Departamento(cod_dep);
GO

ALTER TABLE Professor
    ADD CONSTRAINT FK_Professor_Departamento
    FOREIGN KEY (cod_dep) REFERENCES Departamento(cod_dep);
GO

ALTER TABLE Curso
    ADD CONSTRAINT FK_Curso_Departamento
    FOREIGN KEY (cod_dep) REFERENCES Departamento(cod_dep);
GO

ALTER TABLE Turma
    ADD CONSTRAINT FK_Turma_Curso
    FOREIGN KEY (cod_curso) REFERENCES Curso(cod_curso);
GO

ALTER TABLE Aluno
    ADD CONSTRAINT FK_Aluno_Curso
    FOREIGN KEY (cod_curso) REFERENCES Curso(cod_curso);
GO

ALTER TABLE Aluno
    ADD CONSTRAINT FK_Aluno_Turma
    FOREIGN KEY (cod_turma) REFERENCES Turma(cod_turma);
GO

ALTER TABLE prof_disciplina
    ADD CONSTRAINT FK_ProfDisciplina_Professor
    FOREIGN KEY (cod_professor) REFERENCES Professor(cod_professor);
GO

ALTER TABLE prof_disciplina
    ADD CONSTRAINT FK_ProfDisciplina_Disciplina
    FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina);
GO

ALTER TABLE curso_disciplina
    ADD CONSTRAINT FK_CursoDisciplina_Curso
    FOREIGN KEY (cod_curso) REFERENCES Curso(cod_curso);
GO

ALTER TABLE curso_disciplina
    ADD CONSTRAINT FK_CursoDisciplina_Disciplina
    FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina);
GO

ALTER TABLE aluno_disc
    ADD CONSTRAINT FK_AlunoDisc_Aluno
    FOREIGN KEY (RA) REFERENCES Aluno(RA);
GO

ALTER TABLE aluno_disc
    ADD CONSTRAINT FK_AlunoDisc_Disciplina
    FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina);
GO

ALTER TABLE historico
    ADD CONSTRAINT FK_Historico_Aluno
    FOREIGN KEY (RA) REFERENCES Aluno(RA);
GO

ALTER TABLE disc_hist
    ADD CONSTRAINT FK_DiscHist_Historico
    FOREIGN KEY (cod_hist) REFERENCES historico(cod_hist);
GO

ALTER TABLE disc_hist
    ADD CONSTRAINT FK_DiscHist_Disciplina
    FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina);
GO