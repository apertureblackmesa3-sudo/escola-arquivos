CREATE DATABASE cantina_escolar;

USE cantina_escolar;

CREATE TABLE alunos (
    id_aluno INT PRIMARY KEY IDENTITY,
    nome VARCHAR(100) NOT NULL,
    turma VARCHAR(20),
    saldo DECIMAL(10,2) DEFAULT 0.00
);

CREATE TABLE produtos (
    id_produto INT PRIMARY KEY IDENTITY,
    nome_produto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    preco DECIMAL(10,2) NOT NULL,
    quantidade_estoque INT DEFAULT 0
);

CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY IDENTITY,
    id_aluno INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    valor_total DECIMAL(10,2),
    status_pedido VARCHAR(30) DEFAULT 'Pendente',

    FOREIGN KEY (id_aluno) REFERENCES alunos(id_aluno),
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

INSERT INTO alunos (nome, turma, saldo) VALUES ('Ana Souza', '8B', 20.00);
INSERT INTO alunos (nome, turma, saldo) VALUES ('Pedro Lima', '9B', 15.00);

INSERT INTO produtos (nome_produto, categoria, preco, quantidade_estoque)
VALUES ('Coxinha', 'Salgado', 6.00, 30);

INSERT INTO produtos (nome_produto, categoria, preco, quantidade_estoque)
VALUES ('Fogazza', 'Salgado', 10.00, 20);

INSERT INTO produtos (nome_produto, categoria, preco, quantidade_estoque)
VALUES ('Suco de Laranja', 'Bebida', 4.50, 25);

SELECT * FROM alunos;
UPDATE alunos SET saldo = 20 WHERE id_aluno = 1;

SELECT * FROM produtos;
UPDATE produtos SET preco = preco * 1.1 where categoria = 'Salgado';

UPDATE produtos SET preco = preco * 1.1 
where nome_produto = 'Coxinha' or nome_produto = 'Suco de Laranja';

--parte a
select * from alunos;
UPDATE alunos set turma = '8a' where nome = 'Ana Souza'; 
UPDATE alunos set saldo = 25.00 where nome = 'Ana Souza';
UPDATE alunos set turma = '9a' where nome = 'Pedro Lima';
UPDATE alunos set saldo = saldo + 10 .where nome = 'Pedro Lima';
UPDATE alunos set nome = 'Ana Carolina Souza' where nome = 'Ana Souza';

--parte b
select * from produtos;
UPDATE produtos set preco = 6,50 where nome_produto = 'Coxinha';
UPDATE produtos set preco = 5,00 where nome_produto = 'Suco de Laranja';
UPDATE produtos set bebida = 



-- e -> and
-- ou -> or
/*
Parte A — Atualizando dados dos alunos
Altere a turma da aluna Ana Souza para 8B.
Atualize o saldo de Ana Souza para 25.00.
Altere a turma do aluno Pedro Lima para 9A.
Acrescente R$ 10,00 ao saldo de Pedro Lima.
Altere o nome da aluna Ana Souza para Ana Carolina Souza.

Parte B — Atualizando dados dos produtos
Altere o preço da coxinha para R$ 6,50.

Atualize o preço do suco de laranja para R$ 5,00.

Altere a categoria da coxinha para Lanche.

Atualize o estoque de coxinhas para 50 unidades.

Diminua o estoque de sucos de laranja em 5 unidades.

Parte C — Atualizando dados dos pedidos
Altere o status do pedido de número 1 para Concluído.

Atualize a quantidade do pedido de número 1 para 3 unidades.

Altere o valor total do pedido de número 1 para R$ 19,50.

Altere o status do pedido de número 1 para Cancelado.

Atualize a quantidade e o valor total do pedido de número 1 para 1 unidade e R$ 6,50, respectivamente.

*/