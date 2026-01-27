-- Q1
SELECT 
	f.nome_freg AS 'Nome da Freguesia',
     COUNT(CASE WHEN p.titulo = 'Canalizador' THEN 1 END) AS 'Canalizadores'
	FROM FREGUESIA f
	LEFT JOIN PESSOA pe ON pe.id_freg = f.id_freg
	LEFT JOIN PRESTADOR p ON p.nif = pe.nif
	WHERE f.id_conc = ?
	GROUP BY f.nome_freg
	ORDER BY f.nome_freg;

-- Q2
SELECT 
	T_Prestador.ano,
     CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador,
	T_Prestador.total_servicos
	FROM (
	SELECT YEAR(data_aquisicao) AS ano, nif_prestador, COUNT(*) AS total_servicos
	FROM SERVICO
	GROUP BY ano, nif_prestador
	) AS T_Prestador
	INNER JOIN PESSOA pe ON pe.nif = T_Prestador.nif_prestador
	INNER JOIN (
	SELECT ano, MAX(total_servicos) AS MaxServicos
	FROM (
        SELECT YEAR(data_aquisicao) AS ano, nif_prestador, COUNT(*) AS total_servicos
        FROM SERVICO
        GROUP BY ano, nif_prestador
	   ) AS T2
	   GROUP BY ano
	   ) AS T_MaxPorAno
	ON T_Prestador.ano = T_MaxPorAno.ano
	AND T_Prestador.total_servicos = T_MaxPorAno.MaxServicos
	ORDER BY T_Prestador.ano DESC;

-- Q3
SELECT 
	s.id_servico,
     s.data_aquisicao,
     s.nif_cliente,
     CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente,
     'Não Emitida' AS estado_fatura
	FROM SERVICO s
	INNER JOIN PESSOA pe ON s.nif_cliente = pe.nif
	LEFT JOIN FATURA f ON s.id_servico = f.id_servico
	WHERE f.id_fatura IS NULL
	ORDER BY s.nif_cliente;

-- Q4
SELECT
	DISTINCT CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador,
       pe.n_telefone,
       pe.email
	FROM FREGUESIA f
	INNER JOIN PESSOA pe ON pe.id_freg = f.id_freg
	INNER JOIN PRESTADOR p ON p.nif = pe.nif
	WHERE f.id_freg = ?
	AND p.titulo = 'Pintor'
	ORDER BY nome_prestador;

-- Q5
SELECT 
	CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS nome_completo,
     FORMAT(res.duracao_horas, 2) AS duracao_horas, --format usado para termos 2 casas decimais
     res.classificacao
FROM (
    (SELECT 'Mais Tempo de Execução' AS classificacao,
            TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio))/3600 AS duracao_horas,
            s.nif_prestador
     FROM TAREFAS t
     INNER JOIN SERVICO s ON s.id_servico = t.id_servico
     WHERE t.designacao = ?
     ORDER BY duracao_horas DESC
     LIMIT 1)
    UNION ALL
    (SELECT 'Menos Tempo de Execução',
            TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio))/3600,
            s.nif_prestador
     FROM TAREFAS t
     INNER JOIN SERVICO s ON s.id_servico = t.id_servico
     WHERE t.designacao = ?
     ORDER BY duracao_horas ASC
     LIMIT 1)
	) AS res
	INNER JOIN PESSOA p ON p.nif = res.nif_prestador
	ORDER BY res.duracao_horas DESC;

-- Q6
SELECT
	CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente,
       pe.email,
       s.numero_apolice,
       s.data_validade
	FROM PESSOA pe
	INNER JOIN CLIENTE cl ON pe.nif = cl.nif
	LEFT JOIN SEGURO s ON cl.nif = s.nif
	WHERE pe.ultimo_nome = 'Silva'
	ORDER BY pe.primeiro_nome, s.numero_apolice;

-- Q7
SELECT
	CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS NomePrestador,
	s.nif_prestador,
	ts.designacao,
	SUM((TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio))/3600)* t.preco_hora_aplicado * (1 + s.IVA/100)) AS ValorTotal,
	s.IVA
FROM PESSOA p
INNER JOIN SERVICO s ON p.nif = s.nif_prestador
INNER JOIN TIPO_SERVICO ts ON s.id_tipo_servico = ts.id_tipo_servico
INNER JOIN TAREFAS t ON s.id_servico = t.id_servico
INNER JOIN LINHA_FATURA lf ON lf.id_tarefa = t.id_tarefa
WHERE ts.designacao = 'Fisioterapia'
GROUP BY s.nif_prestador, p.primeiro_nome, p.ultimo_nome
ORDER BY ValorTotal DESC;

-- Q8
SELECT 
	DISTINCT CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS nome_cliente,
	CONCAT(p.nome_rua, ', Nº ', p.n_residencia, ' ', p.andar, ', ',p.cod_3_digitos, '-', p.cod_4_digitos) AS morada
	FROM PESSOA p
	INNER JOIN CLIENTE c ON p.nif = c.nif
	INNER JOIN SERVICO s ON s.nif_cliente = c.nif
	WHERE s.data_pagamento IS NULL
	AND s.data_aquisicao < DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
	ORDER BY nome_cliente;

-- Q9
SELECT 
	s.id_servico,
	s.data_aquisicao,
	pr.nif,
	CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome,
	f.id_fatura,
	IF(f.id_fatura IS NOT NULL, 'Paga', 'Não Faturado') AS estado
FROM SERVICO s
LEFT JOIN FATURA f ON f.id_servico = s.id_servico
INNER JOIN PRESTADOR pr ON pr.nif = s.nif_prestador
INNER JOIN PESSOA pe ON pe.nif = s.nif_prestador
WHERE s.IVA = 0
ORDER BY s.id_servico;

-- Q10
SELECT 
	CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador,
	s.nif_prestador,
	ROUND(AVG(TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio))/3600),1) AS tempo_medio,
	COUNT(s.id_servico) AS total_servicos
FROM SERVICO s
INNER JOIN TAREFAS t ON s.id_servico = t.id_servico
INNER JOIN PESSOA pe ON s.nif_prestador = pe.nif
WHERE s.id_tipo_servico IN (
    SELECT id_tipo_servico
    FROM TIPO_SERVICO
    WHERE designacao LIKE 'Carro%'
)
GROUP BY s.nif_prestador, nome_prestador
ORDER BY tempo_medio ASC;

-- Q11
SELECT 
	CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador,
	s.nif_prestador,
	COUNT(s.id_servico) AS total,
	YEAR(s.data_aquisicao) AS ano
FROM SERVICO s
INNER JOIN PESSOA pe ON s.nif_prestador = pe.nif
WHERE s.id_tipo_servico = 2
  AND YEAR(s.data_aquisicao) = 2024
GROUP BY s.nif_prestador, nome_prestador, ano
HAVING COUNT(s.id_servico) > 1
ORDER BY total DESC;

-- Q12
SELECT
	CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente,
	sg.tipo_seguro,
	ts.designacao AS tipo_servico,
	s.data_aquisicao
FROM SEGURO sg
INNER JOIN PESSOA pe ON sg.nif = pe.nif
LEFT JOIN SERVICO s ON s.nif_cliente = sg.nif
LEFT JOIN TIPO_SERVICO ts ON s.id_tipo_servico = ts.id_tipo_servico
ORDER BY nome_cliente;

-- Q13
SELECT
	CONCAT(pp.primeiro_nome, ' ', pp.ultimo_nome) AS nome_prestador,
	cp.nome_conc AS concelho_prestador,
	CONCAT(pc.primeiro_nome, ' ', pc.ultimo_nome) AS nome_cliente,
	cc.nome_conc AS concelho_cliente,
	s.data_aquisicao,
	ts.designacao AS tipo_servico
FROM SERVICO s
INNER JOIN PESSOA pp ON s.nif_prestador = pp.nif
INNER JOIN CONCELHO cp ON pp.id_conc = cp.id_conc
INNER JOIN PESSOA pc ON s.nif_cliente = pc.nif
INNER JOIN CONCELHO cc ON pc.id_conc = cc.id_conc
INNER JOIN TIPO_SERVICO ts ON s.id_tipo_servico = ts.id_tipo_servico
WHERE cp.id_conc <> cc.id_conc
ORDER BY nome_prestador, nome_cliente, s.data_aquisicao;
