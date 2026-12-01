SELECT *
FROM pessoa;

SELECT nome, email, data_nasc
FROM pessoa;

SELECT nome, email, data_nasc
FROM pessoa
OFFSET 2 LIMIT 6;

SELECT nome, email, EXTRACT(YEAR FROM AGE(CURRENT_DATE, data_nasc)) AS idade
FROM pessoa;

SELECT COUNT(*) AS quantidade_agendamentos
FROM agendamento;

SELECT dh_consulta,
       'R$ ' || ROUND(valor_consulta * 0.95, 2) AS valor_com_desconto
FROM agendamento;

SELECT p.nome, p.cpf, p.email
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
WHERE pac.plano_de_saude = FALSE;

SELECT *
FROM agendamento
WHERE EXTRACT(MONTH FROM dh_agendamento) = EXTRACT(MONTH FROM dh_consulta)
  AND EXTRACT(YEAR FROM dh_agendamento) = EXTRACT(YEAR FROM dh_consulta);

SELECT p.cpf, p.nome, p.email
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
WHERE p.telefone IS NULL;

SELECT CAST(dh_consulta AS DATE) AS data_consulta
FROM agendamento
WHERE valor_consulta BETWEEN 50.00 AND 100.00;

SELECT p.cpf, p.nome, p.email
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
WHERE p.endereco ILIKE '%Natal%';

SELECT p.cpf, p.nome, p.email, p.data_nasc
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
ORDER BY p.data_nasc ASC;

SELECT COUNT(*) AS qtd_pacientes_sem_plano
FROM paciente
WHERE plano_de_saude = FALSE;

SELECT CAST(dh_consulta AS DATE) AS dia_consulta,
       MAX(valor_consulta) AS maior_valor,
       MIN(valor_consulta) AS menor_valor
FROM agendamento
GROUP BY CAST(dh_consulta AS DATE);

SELECT AVG(valor_consulta) AS media_valor_dezembro
FROM agendamento
WHERE EXTRACT(MONTH FROM dh_consulta) = 12;

SELECT DISTINCT p.nome, p.email
FROM pessoa p
INNER JOIN paciente pac ON p.cpf = pac.cpf
INNER JOIN agendamento a ON pac.codigo = a.cod_paciente
WHERE EXTRACT(DAY FROM a.dh_consulta) = EXTRACT(DAY FROM p.data_nasc)
  AND EXTRACT(MONTH FROM a.dh_consulta) = EXTRACT(MONTH FROM p.data_nasc);

SELECT p.nome, p.email, p.cpf, e.descricao AS especialidade
FROM pessoa p
INNER JOIN medico m ON p.cpf = m.cpf
INNER JOIN medico_especialidade me ON m.crm = me.crm
INNER JOIN especialidade e ON me.identificador = e.identificador;

SELECT m.crm, p.nome AS medico, COUNT(a.dh_consulta) AS quantidade_consultas
FROM medico m
INNER JOIN pessoa p ON m.cpf = p.cpf
LEFT JOIN agendamento a ON m.crm = a.crm_medico
GROUP BY m.crm, p.nome;
