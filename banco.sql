-- Criação do banco (opcional para MySQL)
CREATE DATABASE IF NOT EXISTS sistema_antidoping;
USE sistema_antidoping;

-- Tabela de atletas
CREATE TABLE atletas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    modalidade VARCHAR(50)
);

-- Tabela de exames
CREATE TABLE exames (
    id INT PRIMARY KEY AUTO_INCREMENT,
    atleta_id INT,
    tipo_exame VARCHAR(100),
    data_exame DATE,
    resultado VARCHAR(50),
    FOREIGN KEY (atleta_id) REFERENCES atletas(id)
);

-- Inserção dos atletas
INSERT INTO atletas (nome, modalidade) VALUES
('João Pereira', 'Futebol'),
('Lucas Andrade', 'Atletismo'),
('Rafael Souza', 'Natação'),
('Carlos Mendonça', 'Futebol'),
('Bruno Carvalho', 'Ciclismo');

-- Inserção dos exames
INSERT INTO exames (atleta_id, tipo_exame, data_exame, resultado) VALUES
(1, 'Antidoping - Urina', '2025-11-10', 'Negativo'),
(2, 'Antidoping - Sangue', '2025-11-08', 'Negativo'),
(3, 'Hemograma Completo', '2025-11-12', 'Normal'),
(4, 'Antidoping - Urina', '2025-11-15', 'Positivo'),
(5, 'Teste de VO2 Máximo', '2025-11-09', 'Aprovado');