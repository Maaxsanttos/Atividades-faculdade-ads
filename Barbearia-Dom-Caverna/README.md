# Sistema de Agendamentos — Barbearia Dom Caverna

Projeto acadêmico de banco de dados relacional para uma barbearia. O sistema permite cadastrar clientes, barbeiros, serviços e horários de atendimento, além de registrar e consultar agendamentos. Os scripts usam dados fictícios para demonstrar inserções, consultas, atualizações e exclusões.

## Estrutura do banco de dados

| Tabela | Chave primária | Relações e regras |
| --- | --- | --- |
| `Cliente` | `id_cliente` | O CPF tem a restrição `UNIQUE` para evitar duplicidade. |
| `Barbeiro` | `id_barbeiro` | Um barbeiro pode ter vários horários de atendimento. |
| `Serviço` | `id_servico` | Registra o preço em reais e a duração em minutos. |
| `Horário_atendimento` | `id_horario` | A chave estrangeira `id_barbeiro` vincula o horário a um barbeiro cadastrado. |
| `Agendamento` | `id_agendamento` | As chaves estrangeiras `id_cliente`, `id_servico` e `id_horario` vinculam o agendamento ao cliente, ao serviço e ao horário. |

## Pré-requisitos

- MySQL Server 8.0 em execução.
- MySQL Workbench com uma conexão local configurada.
- Usuário MySQL com permissão para criar o banco e executar os scripts.
- Arquivos SQL em UTF-8 para preservar os acentos nos nomes das tabelas.

## Ordem de execução

Abra os arquivos no MySQL Workbench e execute-os na ordem abaixo. Para reproduzir a carga inicial, use o schema `barbearia_dom_caverna` em uma instalação nova, sem tabelas ou registros de execuções anteriores, pois os `INSERT`s usam IDs fixos.

1. **`01_estrutura.sql`** — Cria o banco `barbearia_dom_caverna` e as cinco tabelas, com suas chaves primárias e estrangeiras.
2. **`02_povoamento.sql`** — Insere os dados fictícios. Cadastra primeiro os clientes, barbeiros e serviços, depois os horários e, por último, os agendamentos.
3. **`03_consultas.sql`** — Lista os agendamentos confirmados por data e hora e os cancelados com o nome do barbeiro. Execute antes do `04` para conferir os resultados da carga inicial. A consulta de confirmados deve retornar os IDs `2`, `1` e `5`, nessa ordem. A de cancelados deve retornar o ID `4`.
4. **`04_modificacoes.sql`** — Execute primeiro os três `UPDATE`s e depois os três `DELETE`s. As atualizações confirmam o agendamento `3`, alteram o preço da Barba para `32.00` e atualizam o e-mail de Thiago Augusto, cliente `3`. A exclusão do agendamento cancelado `4` deve ocorrer antes da exclusão do horário `4`, pois o agendamento referencia esse horário.

## Teste da exclusão do serviço temporário

O serviço `99` é usado apenas no teste do terceiro `DELETE`. Antes de executar esse comando, cadastre o registro na mesma conexão do Workbench:

```sql
USE barbearia_dom_caverna;

INSERT INTO Serviço (id_servico, nome, valor, duracao)
VALUES (99, 'Serviço de teste', 10.00, 15);
```

Depois, execute o terceiro `DELETE` do `04_modificacoes.sql`. Ele remove o serviço somente se o ID e o nome corresponderem e se nenhum agendamento estiver vinculado a ele. Confira no painel **Action Output** se o comando afetou uma linha.