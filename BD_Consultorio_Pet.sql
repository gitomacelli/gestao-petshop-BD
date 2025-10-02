CREATE DATABASE consultorio_pet;

USE consultorio_pet;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Vacina;
DROP TABLE IF EXISTS CartaoVacinacao;
DROP TABLE IF EXISTS Atendimento;
DROP TABLE IF EXISTS Cachorro;
DROP TABLE IF EXISTS Gato;
DROP TABLE IF EXISTS Pet;
DROP TABLE IF EXISTS Veterinario;
DROP TABLE IF EXISTS Sala;
DROP TABLE IF EXISTS Tutor;
DROP TABLE IF EXISTS Produto;
DROP TABLE IF EXISTS Compra;
DROP TABLE IF EXISTS Servico;
SET FOREIGN_KEY_CHECKS = 1;


CREATE TABLE Tutor (
  id_tutor INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  email VARCHAR(150),
  telefone VARCHAR(30),
  endereco_logradouro VARCHAR(200),
  endereco_numero VARCHAR(20),
  endereco_bairro VARCHAR(100),
  endereco_cidade VARCHAR(100),
  endereco_uf CHAR(2),
  endereco_cep VARCHAR(20),
  data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


CREATE TABLE Sala (
  id_sala INT AUTO_INCREMENT PRIMARY KEY,
  num_sala VARCHAR(10) NOT NULL,
  andar VARCHAR(20)
) ENGINE=InnoDB;


CREATE TABLE Veterinario (
  id_vet INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  especialidade VARCHAR(100),
  contato_email VARCHAR(150),
  telefone VARCHAR(30),
  registro_profissional VARCHAR(50) UNIQUE
) ENGINE=InnoDB;


CREATE TABLE Pet (
  id_pet INT AUTO_INCREMENT PRIMARY KEY,
  id_tutor INT NOT NULL,
  nome VARCHAR(120) NOT NULL,
  especie VARCHAR(50) NOT NULL, -- ex: 'Cachorro', 'Gato', 'Outro'
  raca VARCHAR(100),
  sexo ENUM('M','F','I') DEFAULT 'I',
  data_nascimento DATE,
  observacoes TEXT,
  criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_pet_tutor FOREIGN KEY (id_tutor) REFERENCES Tutor(id_tutor)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE Cachorro (
  id_pet INT PRIMARY KEY,
  porte ENUM('Pequeno','Medio','Grande') DEFAULT 'Medio',
  CONSTRAINT fk_cachorro_pet FOREIGN KEY (id_pet) REFERENCES Pet(id_pet)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE Gato (
  id_pet INT PRIMARY KEY,
  pelagem ENUM('Curta','Longa','Semi-longa') DEFAULT 'Curta',
  CONSTRAINT fk_gato_pet FOREIGN KEY (id_pet) REFERENCES Pet(id_pet)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE CartaoVacinacao (
  id_pet INT NOT NULL,
  num_cartao VARCHAR(50) NOT NULL,
  data_emissao DATE,
  observacoes TEXT,
  PRIMARY KEY (id_pet, num_cartao),
  CONSTRAINT fk_cv_pet FOREIGN KEY (id_pet) REFERENCES Pet(id_pet)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE Vacina (
  id_vacina INT AUTO_INCREMENT PRIMARY KEY,
  id_pet INT NOT NULL,
  nome_vacina VARCHAR(150) NOT NULL,
  data_aplicacao DATE,
  lote VARCHAR(80),
  aplicador VARCHAR(150),
  observacoes TEXT,
  CONSTRAINT fk_vacina_pet FOREIGN KEY (id_pet) REFERENCES Pet(id_pet)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE Atendimento (
  id_atendimento INT AUTO_INCREMENT PRIMARY KEY,
  id_pet INT NOT NULL,
  id_vet INT NOT NULL,
  id_sala INT NOT NULL,
  data_hora DATETIME NOT NULL,
  tipo_servico ENUM('Consulta','Emergencia','BanhoTosa','Internacao','Vacina','Outro') DEFAULT 'Consulta',
  diagnostico TEXT,
  prescricao TEXT,
  valor DECIMAL(10,2) DEFAULT 0.00,
  criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_atend_pet FOREIGN KEY (id_pet) REFERENCES Pet(id_pet)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_atend_vet FOREIGN KEY (id_vet) REFERENCES Veterinario(id_vet)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_atend_sala FOREIGN KEY (id_sala) REFERENCES Sala(id_sala)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE Servico (
  id_servico INT AUTO_INCREMENT PRIMARY KEY,
  descricao VARCHAR(150) NOT NULL,
  duracao_minutos INT,
  preco DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;


CREATE TABLE Produto (
  id_produto INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(200) NOT NULL,
  descricao TEXT,
  preco DECIMAL(10,2) NOT NULL,
  estoque INT DEFAULT 0
) ENGINE=InnoDB;


CREATE TABLE Compra (
  id_compra INT AUTO_INCREMENT PRIMARY KEY,
  id_tutor INT NOT NULL,
  data_compra DATETIME DEFAULT CURRENT_TIMESTAMP,
  valor_total DECIMAL(12,2) DEFAULT 0.00,
  CONSTRAINT fk_compra_tutor FOREIGN KEY (id_tutor) REFERENCES Tutor(id_tutor)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE CompraItem (
  id_compra INT NOT NULL,
  id_produto INT NOT NULL,
  quantidade INT NOT NULL DEFAULT 1,
  preco_unitario DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id_compra, id_produto),
  CONSTRAINT fk_ci_compra FOREIGN KEY (id_compra) REFERENCES Compra(id_compra)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_ci_produto FOREIGN KEY (id_produto) REFERENCES Produto(id_produto)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


ALTER TABLE Pet ADD CONSTRAINT chk_especie CHECK (especie IN ('Cachorro','Gato','Outro'));


-- TUTORES
INSERT INTO Tutor (nome, email, telefone, endereco_logradouro, endereco_numero, endereco_bairro, endereco_cidade, endereco_uf, endereco_cep)
VALUES
('Gabrielle Maia', 'gabrielle@gmail.com', '+55 61 99999-0001', 'Rua das Flores', '123', 'Centro', 'Brasilia', 'DF', '01000-000'),
('Giovanna Tomacelli', 'gio.tomacelli@gmail.com', '+55 61 98888-1111', 'Av. Brasil', '456', 'Taguatinga', 'Brasilia', 'DF', '22000-000');

-- SALAS
INSERT INTO Sala (num_sala, andar) VALUES ('101', '1'), ('202', '2');

-- VETERINÁRIOS
INSERT INTO Veterinario (nome, especialidade, contato_email, telefone, registro_profissional)
VALUES
('Dra. Ana Valentina', 'Clínica Geral', 'ana.vet@clinicavet.com', '+55 61 95555-0000', 'CRMV-12345'),
('Dra. Marina Medeiros', 'Cirurgia', 'marina.med@vet.com', '+55 61 94444-1111', 'CRMV-54321');

-- PETS
INSERT INTO Pet (id_tutor, nome, especie, raca, sexo, data_nascimento)
VALUES
(1, 'Bobby', 'Cachorro', 'Labrador', 'M', '2024-05-10'),
(1, 'Mia', 'Gato', 'Siamês', 'F', '2024-08-01'),
(2, 'Rex', 'Cachorro', 'Vira-lata', 'M', '2024-11-20');

-- Criando especializações
INSERT INTO Cachorro (id_pet, porte) VALUES (1, 'Grande'), (3, 'Medio');
INSERT INTO Gato (id_pet, pelagem) VALUES (2, 'Curta');

-- CARTÃO VACINAÇÃO (fraca)
INSERT INTO CartaoVacinacao (id_pet, num_cartao, data_emissao, observacoes)
VALUES
(1, 'CV-0001', '2020-05-15', 'Cartão inicial do Bobby'),
(2, 'CV-0002', '2022-08-10', 'Cartão da Mia');

-- VACINAS (multivalorado)
INSERT INTO Vacina (id_pet, nome_vacina, data_aplicacao, lote, aplicador)
VALUES
(1, 'V8', '2024-11-27', 'L123', 'Dra. Ana'),
(1, 'Raiva', '2025-01-10', 'R456', 'Dra. Ana'),
(2, 'Tríplice Felina', '2024-09-01', 'F789', 'Clínica XYZ');

-- ATENDIMENTOS (associativa/ternária)
INSERT INTO Atendimento (id_pet, id_vet, id_sala, data_hora, tipo_servico, diagnostico, prescricao, valor)
VALUES
(1, 1, 1, '2025-03-05 10:30:00', 'Consulta', 'Otite', 'Limpeza auricular + antibiótico 7 dias', 150.00),
(1, 2, 2, '2025-07-12 14:00:00', 'Outro', 'Tumor subcutâneo', 'Cirurgia realizada', 1200.00),
(2, 1, 1, '2025-01-20 09:00:00', 'Vacina', 'Vacinação anual', 'Nenhuma', 80.00);

-- SERVIÇOS
INSERT INTO Servico (descricao, duracao_minutos, preco) VALUES
('Banho simples', 40, 60.00),
('Tosa completa', 90, 120.00),
('Hospedagem 1 diária', 1440, 80.00);

-- PRODUTOS
INSERT INTO Produto (nome, descricao, preco, estoque) VALUES
('Ração Premium 10kg', 'Ração seca para cães adultos', 199.90, 20),
('Shampoo Pet', 'Shampoo neutro para animais', 25.50, 50);

-- COMPRAS 
INSERT INTO Compra (id_tutor, data_compra, valor_total) VALUES (1, '2025-07-18 15:00:00', 225.40);
INSERT INTO CompraItem (id_compra, id_produto, quantidade, preco_unitario) VALUES (1, 1, 1, 199.90), (1, 2, 1, 25.50);



-- 1) Listar pets com seus tutores
SELECT p.id_pet, p.nome AS nome_pet, p.especie, p.raca, t.nome AS nome_tutor, t.email
FROM Pet p
JOIN Tutor t ON p.id_tutor = t.id_tutor ORDER BY t.nome, p.nome;

-- 2) Última vacina aplicada para cada pet
SELECT v.id_pet, p.nome AS pet_nome, v.nome_vacina, v.data_aplicacao
FROM Vacina v
JOIN Pet p ON v.id_pet = p.id_pet
WHERE (v.id_pet, v.data_aplicacao) IN (
  SELECT id_pet, MAX(data_aplicacao) FROM Vacina GROUP BY id_pet
);

-- 3) Atendimentos de um pet entre datas
SELECT a.id_atendimento, p.nome 
	AS pet, v.nome 
	AS veterinario, s.num_sala, a.data_hora, a.tipo_servico, a.diagnostico
FROM Atendimento a
JOIN Pet p ON a.id_pet = p.id_pet
JOIN Veterinario v ON a.id_vet = v.id_vet
JOIN Sala s ON a.id_sala = s.id_sala
WHERE a.data_hora BETWEEN '2025-01-01' AND '2025-12-31'
ORDER BY a.data_hora DESC;

-- 4) Veterinários com quantidade de atendimentos
SELECT vt.id_vet, vt.nome, COUNT(a.id_atendimento) AS total_atendimentos
FROM Veterinario vt
LEFT JOIN Atendimento a ON vt.id_vet = a.id_vet
GROUP BY vt.id_vet, vt.nome
ORDER BY total_atendimentos DESC;

-- 5) Produtos com estoque baixo 
SELECT id_produto, nome, estoque FROM Produto WHERE estoque < 10;

-- 6) Mostrar histórico completo de atendimentos de um tutor (todos os pets)
SELECT t.id_tutor, t.nome 
	AS tutor, p.id_pet, p.nome 
	AS pet, a.id_atendimento, a.data_hora, a.tipo_servico, a.diagnostico
FROM Tutor t
JOIN Pet p ON p.id_tutor = t.id_tutor
JOIN Atendimento a ON a.id_pet = p.id_pet
WHERE t.id_tutor = 1
ORDER BY a.data_hora DESC;

-- -------------------------------------------

-- 1) Atualizar telefone do tutor
UPDATE Tutor SET telefone = '+55 61 98888-7777' WHERE id_tutor = 1;

-- 2) Atualizar diagnóstico de um atendimento
UPDATE Atendimento SET diagnostico = CONCAT(diagnostico, ' | Revisado em ', CURRENT_DATE)
WHERE id_atendimento = 1;

-- 3) Marcar vacina aplicada (inserir novo registro)
INSERT INTO Vacina (id_pet, nome_vacina, data_aplicacao, lote, aplicador, observacoes)
VALUES (1, 'V8 - Reforço', CURRENT_DATE, 'L999', 'Dra. Ana', 'Reforço anual');

-- 4) Exemplo de atualização em lote: reduzir estoque após venda
START TRANSACTION;
UPDATE Produto SET estoque = estoque - 1 WHERE id_produto = 1 AND estoque >= 1;
COMMIT;

-- 5) Inserir um novo pet + cartão de vacinação em transação 
START TRANSACTION;
INSERT INTO Pet (id_tutor, nome, especie, raca, sexo, data_nascimento)
VALUES (1, 'Luna', 'Cachorro', 'Poodle', 'F', '2025-10-02');
SET @last_pet_id = LAST_INSERT_ID();
INSERT INTO Cachorro (id_pet, porte) VALUES (@last_pet_id, 'Pequeno');
INSERT INTO CartaoVacinacao (id_pet, num_cartao, data_emissao) 
VALUES (@last_pet_id, CONCAT('CV-', LPAD(@last_pet_id,4,'0')), CURRENT_DATE);
COMMIT;