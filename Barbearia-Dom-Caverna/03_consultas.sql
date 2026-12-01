USE barbearia_dom_caverna;

-- Lista até três agendamentos confirmados, em ordem de data e horário.
SELECT Agendamento.id_agendamento, Cliente.nome, Agendamento.status, Serviço.nome AS nome_servico, Horário_atendimento.data, Horário_atendimento.hora_inicio
FROM Agendamento
JOIN Cliente ON Agendamento.id_cliente = Cliente.id_cliente
JOIN Serviço ON Agendamento.id_servico = Serviço.id_servico
JOIN Horário_atendimento ON Agendamento.id_horario = Horário_atendimento.id_horario
WHERE Agendamento.status = 'Confirmado'
ORDER BY Horário_atendimento.data ASC, Horário_atendimento.hora_inicio ASC
LIMIT 3;

-- Lista até três agendamentos cancelados e mostra o barbeiro de cada horário.
SELECT Agendamento.id_agendamento, Barbeiro.nome AS nome_barbeiro, Agendamento.status, Horário_atendimento.data, Horário_atendimento.hora_inicio
FROM Agendamento
JOIN Horário_atendimento ON Agendamento.id_horario = Horário_atendimento.id_horario
JOIN Barbeiro ON Horário_atendimento.id_barbeiro = Barbeiro.id_barbeiro
WHERE Agendamento.status = 'Cancelado'
ORDER BY Horário_atendimento.data DESC, Horário_atendimento.hora_inicio DESC
LIMIT 3;

SELECT id_cliente, nome, email
FROM Cliente
WHERE id_cliente = 3;