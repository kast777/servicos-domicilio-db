
-- Q1. Listar o número de prestadores de serviços do tipo CANALIZADOR que existem em cada
-- Freguesia de um determinado Concelho, incluindo as freguesias sem canalizadores;


SELECT
f.nome_freg AS 'Nome da Freguesia',
COUNT(t.nif) AS 'Canalizadores'
FROM FREGUESIA f
LEFT JOIN PESSOA pe ON pe.id_freg = f.id_freg
LEFT JOIN PRESTADOR p ON p.nif = pe.nif
LEFT JOIN (
SELECT nif
FROM PRESTADOR 
WHERE titulo = 'Canalizador'
) AS t ON t.nif = pe.nif
WHERE f.id_conc = 124 -- Lisboa, colocar 209 para Porto
GROUP BY f.nome_freg
ORDER BY f.nome_freg;
	
	
-- Q2. Qual o prestador que realizou mais serviços em cada ano, ordenado decrescentemente pelo ano; 
-- Correção

SELECT
    T_Prestador.ano,
    CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador,
    T_Prestador.total_servicos
FROM
    -- 1. Subconsulta para calcular o total de serviços por prestador por ano
    (SELECT
        YEAR(data_aquisicao) AS ano,
        nif_prestador,
        COUNT(nif_prestador) AS total_servicos
    FROM
        SERVICO
    GROUP BY
        ano, nif_prestador
    ) AS T_Prestador
JOIN
    PESSOA pe ON pe.nif = T_Prestador.nif_prestador
INNER JOIN
    -- 2. Subconsulta para encontrar o MÁXIMO de serviços em cada ano
    (SELECT
        ano,
        MAX(total_servicos) AS MaxServicos
    FROM 
        -- Usa o resultado da Subconsulta T_Prestador como base para o cálculo do MAX
        (SELECT
            YEAR(data_aquisicao) AS ano,
            nif_prestador,
            COUNT(nif_prestador) AS total_servicos
        FROM
            SERVICO
        GROUP BY
            ano, nif_prestador
        ) AS T_Calculo_Max 
    GROUP BY
        ano
    ) AS T_MaxPorAno    
ON T_Prestador.ano = T_MaxPorAno.ano 
AND T_Prestador.total_servicos = T_MaxPorAno.MaxServicos
ORDER BY
    T_Prestador.ano DESC;   
    
    
    
-- Q3. Listar todas as faturas não pagas, ordenada pelo Número de Identificação Fiscal (NIF) dos clientes;

SELECT
    s.id_servico,
    s.data_aquisicao,
    s.nif_cliente,
    CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente,
    'Não Emitida' AS estado_fatura
FROM
    SERVICO s
JOIN
    PESSOA pe ON s.nif_cliente = pe.nif -- Obtém o nome do cliente
LEFT JOIN
    FATURA f ON s.id_servico = f.id_servico -- Tenta encontrar a fatura
WHERE
    f.id_fatura IS NULL -- Filtra onde a fatura NÃO existe (Serviço não faturado)
ORDER BY
    s.nif_cliente;



-- Q4. Listar os prestadores de serviços de PINTURA existentes numa determinada Freguesia, indicando
-- o nome (nome próprio e apelido) bem como o contacto telefónico e email de cada prestador;

SELECT DISTINCT
    CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador,
    pe.n_telefone  AS telefone,
    pe.email
FROM 
    FREGUESIA f 
JOIN 
    PESSOA pe ON pe.id_freg = f.id_freg 
JOIN 
    PRESTADOR p ON p.nif = pe.nif 
WHERE 
    f.id_freg = 23 -- Benfica 
    AND p.titulo = 'Pintor'
ORDER BY nome_prestador;

-- Q5. Para uma determinada tarefa executada nos serviços qual o prestador que demorou mais e menos
-- tempo a executá-la;


-- Durou mais tempo a pintar
SELECT
    t.designacao,
    CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS prestador_mais_tempo,
    TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600 AS duracao_horas
FROM
    TAREFAS t 
JOIN 
    SERVICO s ON s.id_servico = t.id_servico
JOIN 
    PESSOA p ON p.nif = s.nif_prestador
WHERE 
    t.designacao = 'Pintura de um quarto de 12m2 com preparação de superfície'
ORDER BY 
    duracao_horas DESC
LIMIT 1;

-- Durou menos tempo a pintar
SELECT
    t.designacao,
    CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS prestador_menos_tempo,
    TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600 AS duracao_horas
FROM
    TAREFAS t 
JOIN 
    SERVICO s ON s.id_servico = t.id_servico
JOIN 
    PESSOA p ON p.nif = s.nif_prestador
WHERE 
    t.designacao = 'Pintura de um quarto de 12m2 com preparação de superfície'
ORDER BY 
    duracao_horas ASC
LIMIT 1;

-- União dos dois

SELECT
    CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS nome_completo,
    resultados.designacao,
    resultados.duracao_horas,
    resultados.classificacao
FROM
(
    -- 1. PRESTADOR QUE DEMOROU MAIS TEMPO
    (SELECT
        'Mais Tempo de Execução' AS classificacao,
        t.designacao,
        s.nif_prestador,
        TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600 AS duracao_horas
    FROM TAREFAS t 
    JOIN SERVICO s ON s.id_servico = t.id_servico
    -- FILTRO CORRIGIDO: usando t.designacao
    WHERE t.designacao = 'Pintura de um quarto de 12m2 com preparação de superfície'
    ORDER BY duracao_horas DESC
    LIMIT 1)

    UNION ALL

    -- 2. PRESTADOR QUE DEMOROU MENOS TEMPO
    (SELECT
        'Menos Tempo de Execução' AS classificacao,
        t.designacao,
        s.nif_prestador,
        TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600 AS duracao_horas
    FROM TAREFAS t 
    JOIN SERVICO s ON s.id_servico = t.id_servico
    -- FILTRO CORRIGIDO: usando t.designacao
    WHERE t.designacao = 'Pintura de um quarto de 12m2 com preparação de superfície'
    ORDER BY duracao_horas ASC
    LIMIT 1)
) AS resultados
JOIN PESSOA p ON p.nif = resultados.nif_prestador
ORDER BY resultados.duracao_horas DESC;
		
-- Q6. Listar as apólices e data de validade dos seguros dos clientes com apelido Silva, incluindo os que
-- eventualmente não tenham seguro;

SELECT
    CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente,
    pe.email,
    s.numero_apolice,
    s.data_validade
FROM
    PESSOA pe
JOIN
    CLIENTE cl ON pe.nif = cl.nif  -- Garante que só selecionamos Pessoas que são Clientes
LEFT JOIN
    SEGURO s ON cl.nif = s.nif -- LEFT JOIN para incluir clientes SEM seguro (s.numero_apolice será NULL)
WHERE
    pe.ultimo_nome = 'Silva'
ORDER BY
    pe.primeiro_nome, s.numero_apolice;


-- Q7. Qual o valor de faturação total por cada prestador de serviços do tipo FISIOTERAPIA;

SELECT
    CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS 'Nome do Prestador',
    s.nif_prestador AS 'NIF',
    ts.designacao AS 'Tipo de Serviço',
    -- Calcula o valor total faturado (Preço Base + IVA)
    SUM(
        -- 1. Cálculo do valor base da tarefa: (Duração em Horas) * Preço/Hora
        (TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600) * t.preco_hora_aplicado
        -- 2. Aplicação da taxa de IVA do serviço: * (1 + 0.23) ou (1 + 0.00)
        * (1 + s.IVA / 100)
    ) AS 'Valor Total Faturado',
    s.IVA AS '%IVA Aplicado'
FROM
    PESSOA p
JOIN
    SERVICO s ON p.nif = s.nif_prestador
JOIN
    TIPO_SERVICO ts ON s.id_tipo_servico = ts.id_tipo_servico
JOIN
    TAREFAS t ON s.id_servico = t.id_servico
JOIN
    LINHA_FATURA lf ON lf.id_tarefa = t.id_tarefa -- Crucial: Garante que a tarefa foi faturada
WHERE
    ts.designacao = 'Fisioterapia'
    -- Alternativa (se a designação for diferente): ts.designacao = 'Terapias e Reabilitação'
GROUP BY
    s.nif_prestador
ORDER BY
    'Valor Total Faturado' DESC;


-- Q8. Qual o nome e morada dos clientes que têm faturas por pagar há mais de um ano;


SELECT DISTINCT
    CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente,
    -- Constrói a morada completa
    CONCAT(pe.nome_rua, ', Nº ', pe.n_residencia, ' ', pe.andar, ', ', pe.cod_3_digitos, '-', pe.cod_4_digitos) AS morada_completa
FROM
    PESSOA pe
JOIN
    CLIENTE cl ON pe.nif = cl.nif -- Opcional, mas garante que é um Cliente
JOIN
    SERVICO s ON pe.nif = s.nif_cliente
JOIN
    TAREFAS t ON s.id_servico = t.id_servico
LEFT JOIN
    LINHA_FATURA lf ON lf.id_tarefa = t.id_tarefa
WHERE
    -- 1. Condição: Serviço adquirido há mais de um ano
    s.data_aquisicao < DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
    AND
    -- 2. Condição: A tarefa não tem linha de fatura (Anti-Join = NÃO PAGO)
    lf.num_linha IS NULL
ORDER BY
    nome_cliente;


-- Q9. Listar serviços e respetivos prestadores que executaram serviços isentos de iva (taxa de iva 0%),
-- indicando o número de fatura, se está paga ou não, incluindo os serviços ainda não faturados;

SELECT
    s.id_servico AS 'ID do Serviço',
    s.data_aquisicao AS 'Data de Aquisição',
    pr.nif AS 'NIF Prestador',
    CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS 'Nome Completo do Prestador',
    f.id_fatura,
    -- Usa IF: Se id_fatura for NOT NULL, é 'Paga', caso contrário, é 'Não Faturado'
    IF(f.id_fatura IS NOT NULL, 'Paga', 'Não Faturado') AS 'Estado de Faturacao'
FROM SERVICO s
LEFT JOIN FATURA f ON f.id_servico = s.id_servico 
JOIN PRESTADOR pr ON pr.nif = s.nif_prestador
JOIN PESSOA pe ON pe.nif = s.nif_prestador
WHERE s.IVA = 0
ORDER BY s.id_servico;

-- Q10. Listagem usando uma subquery que contenha o operador IN ou EXISTS;
-- Tempo Médio em Serviços de Automóvel (Usando IN)

SELECT
    CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador,
    s.nif_prestador,
    ROUND(AVG(TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600),1) AS tempo_medio_horas,
    COUNT(s.id_servico) AS total_servicos_automovel
FROM
    SERVICO s
JOIN
    TAREFAS t ON s.id_servico = t.id_servico
JOIN
    PESSOA pe ON s.nif_prestador = pe.nif
WHERE
    -- Usa o operador IN para filtrar apenas os serviços que são de Automóvel
    s.id_tipo_servico IN (
        SELECT 
            id_tipo_servico 
        FROM 
            TIPO_SERVICO 
        WHERE 
            designacao LIKE 'Carro%' -- Assume que os tipos de serviço de automóvel começam por 'Carro'
    )
GROUP BY
    s.nif_prestador, nome_prestador
ORDER BY
    tempo_medio_horas ASC;


-- Q11. Listagem que use restrições por registo e por grupo;
-- Restrições por Registo (WHERE) e por Grupo (HAVING) - Enfermagem

SELECT
    CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador,
    s.nif_prestador,
    COUNT(s.id_servico) AS total_servicos_enfermagem,
    YEAR(s.data_aquisicao) AS ano_servico
FROM
    SERVICO s
JOIN
    PESSOA pe ON s.nif_prestador = pe.nif
WHERE
    -- 1. RESTRIÇÃO POR REGISTO (WHERE): Filtra serviços de ENFERMAGEM (id=2) e o ano de 2024
    s.id_tipo_servico = 2
    AND YEAR(s.data_aquisicao) = 2024
GROUP BY
    s.nif_prestador, nome_prestador, ano_servico
HAVING
    -- 2. RESTRIÇÃO POR GRUPO (HAVING): Filtra apenas grupos com mais de 1 serviço de Enfermagem em 2024
    COUNT(s.id_servico) > 1
ORDER BY
    total_servicos_enfermagem DESC;


-- Q12. Outras interrogações à Base de Dados que considere pertinentes de acordo com o modelo
-- relacional que considerou e com as funcionalidades existentes na aplicação Java/Python.

-- a. Primeira QUERY interessante, que nos dá a lista dos clientes que requisitaram um determinado servico e cujo seu
-- seguro poderá ser útil na faturação

SELECT
    CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente,
    sg.tipo_seguro AS designacao_seguro,
    ts.designacao AS tipo_servico_adquirido,
    s.data_aquisicao,
    -- Coluna de Validação/Similaridade (Repetida para a saída)
    IF (
        -- 1. Regra: Automóvel vs. Carro/Manutenção/Emergência
        (sg.tipo_seguro LIKE '%Automóvel%' OR sg.tipo_seguro LIKE '%Motociclo%') AND ts.designacao LIKE 'Carro%',
        'SIM - PROVÁVEL COBERTURA AUTO',
        IF (
            -- 2. Regra: Habitação/Multiriscos vs. Canalização/Eletricidade/Reparação
            (sg.tipo_seguro LIKE '%Habitação%' OR sg.tipo_seguro LIKE '%Multiriscos%') AND 
            (ts.designacao IN ('Canalização', 'Reparação Doméstica', 'Eletricidade') OR ts.designacao LIKE '%domésticos%'),
            'SIM - PROVÁVEL COBERTURA CASA',
            IF (
                -- 3. Regra: Saúde vs. Fisioterapia/Enfermagem/Massagens
                sg.tipo_seguro LIKE '%Saúde%' AND (ts.designacao IN ('Fisioterapia', 'Enfermagem', 'Massagens', 'Saúde')),
                'SIM - PROVÁVEL COBERTURA SAÚDE',
                'NÃO / SEM RELAÇÃO COM APÓLICE'
            )
        )
    ) AS analise_similaridade
FROM
    SEGURO sg
JOIN
    PESSOA pe ON sg.nif = pe.nif
LEFT JOIN
    SERVICO s ON s.nif_cliente = sg.nif
LEFT JOIN
    TIPO_SERVICO ts ON s.id_tipo_servico = ts.id_tipo_servico
WHERE
    -- Filtra apenas as linhas onde a análise indica uma provável cobertura
    (
        (sg.tipo_seguro LIKE '%Automóvel%' OR sg.tipo_seguro LIKE '%Motociclo%') AND ts.designacao LIKE 'Carro%'
    ) OR (
        (sg.tipo_seguro LIKE '%Habitação%' OR sg.tipo_seguro LIKE '%Multiriscos%') AND 
        (ts.designacao IN ('Canalização', 'Reparação Doméstica', 'Eletricidade') OR ts.designacao LIKE '%domésticos%')
    ) OR (
        sg.tipo_seguro LIKE '%Saúde%' AND (ts.designacao IN ('Fisioterapia', 'Enfermagem', 'Massagens', 'Saúde'))
    )
ORDER BY
    nome_cliente, sg.tipo_seguro, s.data_aquisicao;
    

-- b. Segunda QUERY interessante
-- verificaçao se prestadores de serviços executaram servicos a clientes de concelhos diferentes do seu

SELECT
    -- Prestador
    CONCAT(pp.primeiro_nome, ' ', pp.ultimo_nome) AS nome_prestador,
    cp.nome_conc AS concelho_prestador, -- CORRIGIDO: nome_conc
    
    -- Cliente Servido
    CONCAT(pc.primeiro_nome, ' ', pc.ultimo_nome) AS nome_cliente,
    cc.nome_conc AS concelho_cliente,   -- CORRIGIDO: nome_conc
    
    -- Detalhe do Serviço
    s.data_aquisicao,
    ts.designacao AS tipo_servico
FROM
    SERVICO s
-- LIGAÇÃO AO PRESTADOR
JOIN
    PESSOA pp ON s.nif_prestador = pp.nif 
JOIN
    CONCELHO cp ON pp.id_conc = cp.id_conc 
    
-- LIGAÇÃO AO CLIENTE
JOIN
    PESSOA pc ON s.nif_cliente = pc.nif 
JOIN
    CONCELHO cc ON pc.id_conc = cc.id_conc 
    
-- Detalhe do Serviço
JOIN
    TIPO_SERVICO ts ON s.id_tipo_servico = ts.id_tipo_servico
WHERE cp.id_conc <> cc.id_conc    
ORDER BY
    nome_prestador, nome_cliente, s.data_aquisicao;

-- A resposta é sim, embora seja discutível essa liberdade, poderá ser algo a corrigir futuramente


-- Terceira QUERY

-- Listar as Pessoas que são simultaneamente PRESTADORES e CLIENTES

SELECT
    p.nif,
    CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS nome_completo,
    p.email
FROM
    PESSOA p
-- Liga à tabela PRESTADOR
JOIN
    PRESTADOR pr ON p.nif = pr.nif
-- Liga à tabela CLIENTE
JOIN
    CLIENTE cl ON p.nif = cl.nif
ORDER BY
    nome_completo;
	
	