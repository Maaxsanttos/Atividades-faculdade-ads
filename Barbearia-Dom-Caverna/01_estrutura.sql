CREATE DATABASE IF NOT EXISTS barbearia_dom_caverna;
USE barbearia_dom_caverna;

CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(15),
    cpf VARCHAR(14) UNIQUE,
    email VARCHAR(100)
);

CREATE TABLE Barbeiro (
    id_barbeiro INT PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(15)
);

CREATE TABLE Serviço (
    id_servico INT PRIMARY KEY,
    nome VARCHAR(100),
    valor DECIMAL(10,2),
    duracao INT
);

CREATE TABLE Horário_atendimento (
    id_horario INT PRIMARY KEY,
    id_barbeiro INT NOT NULL,
    data DATE,
    hora_inicio TIME,
    hora_fim TIME,
    FOREIGN KEY (id_barbeiro) REFERENCES Barbeiro(id_barbeiro)
);

CREATE TABLE Agendamento (
    id_agendamento INT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_servico INT NOT NULL,
    id_horario INT NOT NULL,
    status VARCHAR(20),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_servico) REFERENCES Serviço(id_servico),
    FOREIGN KEY (id_horario) REFERENCES Horário_atendimento(id_horario)
);