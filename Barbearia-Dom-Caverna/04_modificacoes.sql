USE barbearia_dom_caverna;

-- Confirma o agendamento 3 se ele ainda estiver pendente.
UPDATE Agendamento
SET status = 'Confirmado'
WHERE id_agendamento = 3 AND status = 'Pendente';

-- Atualiza o preço do serviço Barba, cadastrado com ID 2.
UPDATE Serviço
SET valor = 32.00
WHERE id_servico = 2;

-- Atualiza o e-mail ficticio do Cliente Thiago Augusto, cadastrado com ID 3.
UPDATE Cliente 
SET email = 'Thiago.augusto@exemplo.com'
WHERE id_cliente = 3;

SELECT id_cliente, nome, email
FROM Cliente
WHERE id_cliente = 3;

SELECT id_agendamento, status
FROM Agendamento
WHERE id_agendamento = 3;

SELECT id_servico, nome, valor
FROM Serviço
WHERE id_servico = 2;

SELECT COUNT(*) AS total
FROM Serviço
WHERE id_servico = 2;

-- Exclui o agendamento 4 somente se estiver cancelado.
DELETE FROM Agendamento
WHERE id_agendamento = 4 AND status = 'Cancelado';

-- Exclui o horário 4 somente se nenhum agendamento estiver ligado a ele.
DELETE FROM Horário_atendimento
WHERE id_horario = 4
AND NOT EXISTS (
    SELECT 1
    FROM Agendamento
    WHERE id_horario = 4
);

-- Exclui um serviço de teste somente se nenhum agendamento o utilizar.
DELETE FROM Serviço
WHERE id_servico = 99 AND nome = 'Serviço de teste'
AND NOT EXISTS (
    SELECT 1
    FROM Agendamento
    WHERE id_servico = 99
);