-- 1. Listar todos os dados de todas as pessoas cadastradas.
SELECT *
FROM pessoa;

-- 2. Listar nome, e-mail e data de nascimento das pessoas cadastradas.
SELECT nome, email, data_nasc
FROM pessoa;

-- 3. Listar nome, e-mail e data de nascimento da 3ª à 8ª pessoa cadastrada.
SELECT nome, email, data_nasc
FROM pessoa
OFFSET 2 LIMIT 6;

-- 4. Listar nome, e-mail e idade das pessoas cadastradas.
SELECT nome, email, EXTRACT(YEAR FROM AGE(CURRENT_DATE, data_nasc)) AS idade
FROM pessoa;

-- 5. Listar a quantidade de agendamentos.
SELECT COUNT(*) AS quantidade_agendamentos
FROM agendamento;

-- 6. Listar a data/hora das consultas e os respectivos valores com desconto de 5%. Os valores devem ser precedidos com "R$". Por exemplo: R$ 150.00.
SELECT dh_consulta,
       'R$ ' || ROUND(valor_consulta * 0.95, 2) AS valor_com_desconto
FROM agendamento;

-- 7. Listar nome, cpf e e-mail dos pacientes que não possuem plano de saúde.
SELECT p.nome, p.cpf, p.email
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
WHERE pac.plano_de_saude = FALSE;

-- 8. Listar os dados dos agendamentos registrados para o mesmo mês da consulta.
SELECT *
FROM agendamento
WHERE EXTRACT(MONTH FROM dh_agendamento) = EXTRACT(MONTH FROM dh_consulta)
  AND EXTRACT(YEAR FROM dh_agendamento) = EXTRACT(YEAR FROM dh_consulta);

-- 9. Listar cpf, nome e e-mail dos pacientes que não possuem telefone.
SELECT p.cpf, p.nome, p.email
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
WHERE p.telefone IS NULL;

-- 10. Listar a data das consultas cujo valor está entre R$ 50.00 e R$ 100.00.
SELECT CAST(dh_consulta AS DATE) AS data_consulta
FROM agendamento
WHERE valor_consulta BETWEEN 50.00 AND 100.00;

-- 11. Listar cpf, nome e e-mail dos pacientes que moram em "Natal".
SELECT p.cpf, p.nome, p.email
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
WHERE p.endereco ILIKE '%Natal%';

-- 12. Listar cpf, nome, e-mail e data de nascimento dos pacientes ordenados pela data de nascimento.
SELECT p.cpf, p.nome, p.email, p.data_nasc
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
ORDER BY p.data_nasc ASC;

-- 13. Listar a quantidade de pacientes que não possuem plano de saúde.
SELECT COUNT(*) AS qtd_pacientes_sem_plano
FROM paciente
WHERE plano_de_saude = FALSE;

-- 14. Listar o maior e o menor valor das consultas agendadas para cada dia que contém consulta.
SELECT CAST(dh_consulta AS DATE) AS dia_consulta,
       MAX(valor_consulta) AS maior_valor,
       MIN(valor_consulta) AS menor_valor
FROM agendamento
GROUP BY CAST(dh_consulta AS DATE);

-- 15. Listar a média dos valores das consultas agendadas para o mês de Dezembro.
SELECT AVG(valor_consulta) AS media_valor_dezembro
FROM agendamento
WHERE EXTRACT(MONTH FROM dh_consulta) = 12;

-- 16. Listar nome e e-mail das pessoas que agendaram alguma consulta para o dia do seu aniversário.
SELECT DISTINCT p.nome, p.email
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
INNER JOIN agendamento a ON pac.codigo = a.cod_paciente
WHERE EXTRACT(DAY FROM a.dh_consulta) = EXTRACT(DAY FROM p.data_nasc)
  AND EXTRACT(MONTH FROM a.dh_consulta) = EXTRACT(MONTH FROM p.data_nasc);

-- 17. Listar o nome, e-mail, cpf dos médicos e as suas respectivas especialidades.
SELECT p.nome, p.email, p.cpf, e.descricao AS especialidade
FROM pessoa p
INNER JOIN medico m ON p.cpf = m.cpf
INNER JOIN medico_especialidade me ON m.crm = me.crm
INNER JOIN especialidade e ON me.identificador = e.identificador;

-- 18. Listar a quantidade de consultas para cada médico.
SELECT m.crm, p.nome AS medico, COUNT(a.dh_consulta) AS quantidade_consultas
FROM medico m
INNER JOIN pessoa p ON m.cpf = p.cpf
LEFT JOIN agendamento a ON m.crm = a.crm_medico
GROUP BY m.crm, p.nome;
