-- CONSULTAS 
-- Listar todos os animais cadastrados em ordem alfabética.
SELECT nome, especie, raca
FROM animal
ORDER BY nome;

-- Exibir todos os veterinários ativos na clínica.
SELECT nome, crmv
FROM veterinario
WHERE status = 'A';

-- Identificar medicamentos com estoque inferior a 30 unidades.
SELECT nome, estoque
FROM medicamento
WHERE estoque < 30
ORDER BY estoque;

-- Listar todos os animais da espécie cachorro.
SELECT nome, raca
FROM animal
WHERE especie = 'Cachorro';

-- Exibir consultas realizadas durante o mês de março de 2026.
SELECT id_consulta, data_consulta, diagnostico
FROM consulta
WHERE data_consulta BETWEEN '2026-03-01' AND '2026-03-31';

-- Com join
-- Exibir cada animal juntamente com seu tutor responsável.
SELECT
a.nome AS animal,
a.especie,
t.nome AS tutor
FROM animal a
INNER JOIN tutor t
ON a.id_tutor = t.id_tutor;

-- Exibir todas as consultas realizadas, mostrando animal,
-- veterinário responsável, data e diagnóstico.
SELECT
a.nome AS animal,
v.nome AS veterinario,
c.data_consulta,
c.diagnostico
FROM consulta c
INNER JOIN animal a
ON c.id_animal = a.id_animal
INNER JOIN veterinario v
ON c.id_veterinario = v.id_veterinario
ORDER BY c.data_consulta;

-- Listar os veterinários e suas respectivas especialidades.
SELECT
v.nome AS veterinario,
e.nome AS especialidade
FROM veterinario v
INNER JOIN veterinario_especialidade ve
ON v.id_veterinario = ve.id_veterinario
INNER JOIN especialidade e
ON ve.id_especialidade = e.id_especialidade
ORDER BY v.nome;

-- Exibir exames realizados em cada consulta e seus resultados.
SELECT
a.nome AS animal,
e.nome AS exame,
ce.resultado
FROM consulta_exame ce
INNER JOIN consulta c
ON ce.id_consulta = c.id_consulta
INNER JOIN animal a
ON c.id_animal = a.id_animal
INNER JOIN exame e
ON ce.id_exame = e.id_exame;

-- Exibir medicamentos prescritos para cada animal.
SELECT
a.nome AS animal,
m.nome AS medicamento,
p.dosagem,
p.frequencia
FROM prescricao p
INNER JOIN consulta c
ON p.id_consulta = c.id_consulta
INNER JOIN animal a
ON c.id_animal = a.id_animal
INNER JOIN medicamento m
ON p.id_medicamento = m.id_medicamento;

-- do bônus
-- Quantidade de consultas realizadas por animal.
SELECT
a.nome,
COUNT(c.id_consulta) AS total_consultas
FROM animal a
INNER JOIN consulta c
ON a.id_animal = c.id_animal
GROUP BY a.nome
ORDER BY total_consultas DESC;

-- Listar apenas animais que tiveram mais de uma consulta.
SELECT
a.nome,
COUNT(c.id_consulta) AS total_consultas
FROM animal a
INNER JOIN consulta c
ON a.id_animal = c.id_animal
GROUP BY a.nome
HAVING COUNT(c.id_consulta) > 1;

-- Calcular a média de valor dos exames cadastrados.
SELECT
ROUND(AVG(valor), 2) AS media_exames
FROM exame;

-- Identificar o medicamento mais caro utilizando subconsulta.
SELECT
nome,
valor
FROM medicamento
WHERE valor =
(
SELECT MAX(valor)
FROM medicamento
);

-- Listar animais que não possuem prescrição médica registrada.
SELECT
a.nome
FROM animal a
LEFT JOIN consulta c
ON a.id_animal = c.id_animal
LEFT JOIN prescricao p
ON c.id_consulta = p.id_consulta
WHERE p.id_prescricao IS NULL;