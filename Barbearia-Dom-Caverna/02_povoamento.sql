USE barbearia_dom_caverna;

-- Cadastra os clientes que serão referenciados pelos agendamentos.
INSERT INTO Cliente (id_cliente, nome, telefone, cpf, email)
VALUES
    (1, 'Lucas Santos', '11000000001', '000.000.000-01', 'Lucas@exemplo.com'),
    (2, 'Bruno Lima', '11000000002', '000.000.000-02', 'bruno@exemplo.com'),
    (3, 'Thiago Augusto', '11000000003', '000.000.000-03', 'Thiago@exemplo.com');

-- Cadastra os barbeiros antes dos horários vinculados a eles.
INSERT INTO Barbeiro (id_barbeiro, nome, telefone)
VALUES
    (1, 'Anderson Teste', '11000000011'),
    (2, 'Rafael Teste', '11000000012');

-- Cadastra os serviços com preço em reais e duração em minutos.
INSERT INTO `Serviço` (id_servico, nome, valor, duracao)
VALUES
    (1, 'Corte', 49.99, 30),
    (2, 'Barba', 30.00, 30),
    (3, 'Corte e barba', 75.00, 60);

-- Cadastra os horários usando IDs de barbeiros já existentes.
INSERT INTO `Horário_atendimento`
    (id_horario, id_barbeiro, data, hora_inicio, hora_fim)
VALUES
    (1, 1, '2026-12-10', '10:00:00', '10:30:00'),
    (2, 1, '2026-12-10', '09:00:00', '09:30:00'),
    (3, 2, '2026-12-10', '11:00:00', '12:00:00'),
    (4, 2, '2026-12-11', '09:00:00', '09:30:00'),
    (5, 1, '2026-12-11', '10:00:00', '10:30:00');

-- Registra os agendamentos depois de cadastrar clientes, serviços e horários.
INSERT INTO Agendamento
    (id_agendamento, id_cliente, id_servico, id_horario, status)
VALUES
    (1, 1, 1, 1, 'Confirmado'),
    (2, 2, 2, 2, 'Confirmado'),
    (3, 3, 3, 3, 'Pendente'),
    (4, 1, 2, 4, 'Cancelado'),
    (5, 2, 1, 5, 'Confirmado');
    