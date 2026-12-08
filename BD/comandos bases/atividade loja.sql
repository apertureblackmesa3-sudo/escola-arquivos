create database loja;
use database loja;

CREATE TABLE cliente (
cod_clie INT NOT NULL,
nome_clie VARCHAR(20) NOT NULL,
endereco VARCHAR(30),
cidade VARCHAR(15),
cep CHAR(8),
uf CHAR(2),
cnpj CHAR(16),
ie CHAR(12),
PRIMARY KEY (cod_clie)
);
CREATE TABLE vendedor (
cod_ven INT NOT NULL,
nome_ven VARCHAR(20) NOT NULL,
salario_fixo DECIMAL(10,2),
comissao CHAR(1),
PRIMARY KEY (cod_ven)
);
CREATE TABLE produto (
cod_prod INT NOT NULL,
unidade VARCHAR(3),
descricao VARCHAR(20),
val_unit DECIMAL(8,2),
PRIMARY KEY (cod_prod)
);
CREATE TABLE pedido (
num_pedido INT NOT NULL,
pr_entrega INT NOT NULL,
cod_clie INT,
cod_ven INT,
PRIMARY KEY (num_pedido),
FOREIGN KEY (cod_clie) REFERENCES cliente(cod_clie),
FOREIGN KEY (cod_ven) REFERENCES vendedor(cod_ven)
);
CREATE TABLE item_pedido (
num_pedido INT NOT NULL,
cod_prod INT NOT NULL,
quant DECIMAL(8,2),
PRIMARY KEY (num_pedido, cod_prod),
FOREIGN KEY (num_pedido) REFERENCES pedido(num_pedido),
FOREIGN KEY (cod_prod) REFERENCES produto(cod_prod)
);
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(720, 'Ana', 'Rua 17 n 19', 'Niterói', '24358310', 'RJ', '12113231/0001-34', '2134'),
(870, 'Flávio', 'Av. Pres. Vargas, 10', 'São Paulo', '22763931', 'SP', '22534126/9387-9', '4631'),
(110, 'Jorge', 'Rua Caiapó, 13', 'Curitiba', '30078500', 'PR', '14512764/9834-9', NULL),
(222, 'Lúcia', 'Rua Itabira, 123', 'Belo Horizonte', '22124391', 'MG', '283152123/9348-8', '2985'),
(830, 'Mauricio', 'Av. Paulista, 1236', 'São Paulo', '3012683', 'SP', '32816985/7465-6', '9343'),
(130, 'Edmar', 'Rua da Praia, s/n', 'Salvador', '30079300', 'BA', '23463284/234-9', '7121'),
(410, 'Rodolfo', 'Largo da Lapa, 27', 'Rio de Janeiro', '30078900', 'RJ', '12835128/2346-9', '7431'),
(20, 'Beth', 'Av. Climério, 45', 'São Paulo', '25679300', 'SP', '32485126/7326-8', '9280'),
(157, 'Paulo', 'Trav. Moraes, casa 3', 'Londrina', NULL, 'PR', '32848223/324-2', '1923'),
(180, 'Livio', 'Av. Beira Mar, 1256', 'Florianópolis', '30077500', 'SC', '12736571/2347-4', '1111'),
(260, 'Susana', 'Rua Lopes Mandes, 12', 'Niterói', '30046500', 'RJ', '21763571/232-9', '2530'),
(290, 'Renato', 'Rua Meireles, 123', 'São Paulo', '30225900', 'SP', '13276571/1231-4', '1820'),
(390, 'Sebastião', 'Rua da Igreja, 10', 'Uberaba', '30438700', 'MG', '32176547/213-3', '9071'),
(234, 'José', 'Quadra 3, Bl. 3, sl 1003', 'Brasília', '22841650', 'DF', '21763576/1232-3', '2931');

INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES
(209, 'José', 1800.00, 'C'),
(111, 'Carlos', 2490.00, 'A'),
(11, 'João', 2780.00, 'C'),
(240, 'Antônio', 9500.00, 'C'),
(720, 'Felipe', 4600.00, 'A'),
(213, 'Jonas', 2300.00, 'A'),
(101, 'João', 2650.00, 'C'),
(310, 'Josias', 870.00, 'B'),
(250, 'Mauricio', 2930.00, 'B');

INSERT INTO produto (cod_prod, unidade, descricao, val_unit) VALUES
(25, 'KG', 'Queijo', 0.97),
(31, 'BAR', 'Chocolate', 0.87),
(78, 'L', 'Vinho', 2.00),
(22, 'M', 'Linho', 0.11),
(30, 'SAC', 'Açúcar', 0.30),
(53, 'M', 'Linha', 1.80),
(13, 'G', 'Ouro', 6.18),
(45, 'M', 'Madeira', 0.25),
(87, 'M', 'Cano', 1.97),
(77, 'M', 'Papel', 1.05);

INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES
(121, 20, 410, 209),
(97, 20, 720, 101),
(101, 15, 720, 101),
(137, 20, 720, 720),
(148, 20, 720, 101),
(189, 15, 870, 213),
(104, 30, 110, 101),
(203, 30, 830, 250),
(98, 20, 410, 209),
(143, 30, 20, 111),
(105, 30, 180, 240),
(111, 15, 260, 240),
(103, 20, 260, 11),
(91, 20, 260, 11),
(138, 20, 260, 11),
(108, 15, 290, 310),
(119, 30, 390, 250),
(127, 10, 410, 11);

INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES
(121, 25, 10),
(121, 31, 35),
(97, 77, 20),
(101, 31, 9),
(101, 78, 18),
(101, 13, 5),
(98, 77, 5),
(148, 45, 8),
(148, 31, 7),
(148, 77, 3),
(148, 25, 10),
(148, 78, 30),
(104, 53, 32),
(203, 31, 6),
(189, 78, 45),
(143, 31, 20),
(143, 78, 10);