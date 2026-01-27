-- Tabela auxiliar para importar os csv

CREATE TABLE CODIGO_POSTAL_AUX (
    localidade_nome VARCHAR(50), 
    cod_4 CHAR(4),               
    cod_3 CHAR(3)                
);

CREATE TABLE CONC_FREG_AUX (
    nome_conc VARCHAR(50), 
    nome_freg VARCHAR(50)          
);

-- popular a tabela CONCELHO

INSERT INTO CONCELHO (nome_conc)
-- Seleciona todos os nomes de LOCALIDADE, mas apenas uma vez (DISTINCT)
SELECT DISTINCT nome_conc
FROM CONC_FREG_AUX
ORDER BY nome_conc;



-- popular a tabela LOCALIDADE

INSERT INTO LOCALIDADE (nome_loc)
-- Seleciona todos os nomes de LOCALIDADE, mas apenas uma vez (DISTINCT)
SELECT DISTINCT localidade_nome
FROM CODIGO_POSTAL_AUX
ORDER BY localidade_nome;

-- popular a tabela CODIGO_POSTAL, formatar corretamente o código dos 3 dígitos

INSERT INTO CODIGO_POSTAL (cod_3_digitos, cod_4_digitos, id_loc)
SELECT 
    LPAD(AUX.cod_3, 3, '0'), -- Onde ocorre a formatação
    AUX.cod_4,
    LOC.id_loc
FROM CODIGO_POSTAL_AUX AUX
INNER JOIN LOCALIDADE LOC 
    ON AUX.localidade_nome = LOC.nome_loc;

-- Popular a tabela SEGURADORA

INSERT INTO SEGURADORA (nipc, sigla, nome_seg) VALUES
(501234780, 'SSV', 'Seguros Saúde & Vida'),
(502987654, 'LCS', 'Lusitana Companhia de Seguros'),
(503112900, 'AAP', 'Atlas Assurance Portugal'),
(504998320, 'PGS', 'ProtegeSeg Casa e Família'),
(505873120, 'DSN', 'DentalSeguro Nacional'),
(506441220, 'VTR', 'Vectra Seguros Automóvel'),
(507665890, 'GPC', 'GlobalProtect Companhia'),
(508440210, 'UNI', 'Universo Segurador Integrado'),
(509321775, 'CMC', 'Camião & Carro Seguros'),
(510782030, 'HLS', 'HealthLife Seguros Médicos'),
(511990345, 'FTM', 'FuturoMais Seguros'),
(512876443, 'MXS', 'MaxSecure Companhia de Seguros'),
(513442119, 'PZT', 'Protezeta Seguros Gerais'),
(514223987, 'HMS', 'HomeShield Seguros Habitação'),
(515778012, 'ADS', 'AutoDrive Seguros'),
(516334590, 'CLN', 'Clinident Dental Protection'),
(517908201, 'VLS', 'Vitalis Saúde & Bem-Estar'),
(518664902, 'ESS', 'EuroSafe Seguros'),
(519887310, 'ORS', 'Orion Seguros Integrados'),
(520443118, 'BTS', 'BetterTrust Seguradora');

-- Popular a Tabela TIPO_SERVICO

INSERT INTO TIPO_SERVICO (categoria, designacao) VALUES
('Saúde', 'Saúde'),
('Saúde', 'Enfermagem'),
('Saúde', 'Terapias'),
('Saúde', 'Apoio a Idosos'),
('Convencional', 'Pintura'),
('Convencional', 'Canalização'),
('Convencional', 'Eletricidade'),
('Convencional', 'Carpintaria'),
('Manutenção', 'Reparação Doméstica'),
('Manutenção', 'Eletrodomésticos'),
('Manutenção', 'Jardinagem'),
('Automóvel', 'Carro – Manutenção'),
('Automóvel', 'Carro – Limpeza'),
('Automóvel', 'Carro – Emergência'),
('Higiene', 'Limpeza Doméstica'),
('Higiene', 'Desinfeção'),
('Apoio Pessoal', 'Acompanhamento'),
('Apoio Pessoal', 'Entregas ao Domicílio'),
('Bem-Estar', 'Massagens'),
('Bem-Estar', 'Estética ao Domicílio');

-- Popular a Tabela PESSOA

INSERT INTO PESSOA (nif, n_cc, n_ss, n_sns, primeiro_nome, ultimo_nome, email, n_telefone, nome_rua, n_residencia, andar, cod_3_digitos, cod_4_digitos, id_conc, id_freg, id_user) VALUES
('215251531', '51509939 3 VH 2', '15518627932', '522740594', 'Alice', 'Vieira', 'alice.vieira@exemplo.pt', '962624959', 'Rua do Almada', '166', '7D', '220', '4050', 209, 4, 1),
('287935755', '14972867 2 PB 0', '15556451866', '261557787', 'Ana', 'Silva', 'ana.silva@exemplo.pt', '929207997', 'Rua do Bom Sucesso', '30', '7F', '200', '4150', 209, 6, 2),
('274323329', '14043732 7 HD 8', '28057826654', '306047722', 'Bernardo', 'Cunha', 'bernardo.cunha@exemplo.pt', '912400348', 'Avenida da Boavista', '38', '7F', '450', '4050', 209, 4, 3),
('296212408', '92472180 1 UG 2', '23709857410', '103200985', 'Bruno', 'Santos', 'bruno.santos@exemplo.pt', '919930884', 'Avenida da Boavista', '300', '8D', '250', '4100', 209, 2, 4),
('263808498', '96073072 5 RX 9', '18821925501', '804862112', 'Carla', 'Ferreira', 'carla.ferreira@exemplo.pt', '913358681', 'Avenida da Boavista', '239', 'RC', '250', '4100', 209, 2, 5),
('265053671', '51543978 3 VR 5', '19503359263', '602580117', 'Célia', 'Rocha', 'célia.rocha@exemplo.pt', '931469136', 'Avenida Almirante Reis', '23', 'RC', '010', '1000', 124, 8, 6),
('224716247', '19390940 5 MV 9', '28095348814', '745015777', 'Daniel', 'Costa', 'daniel.costa@exemplo.pt', '964349381', 'Rua do Bom Sucesso', '249', '4F', '200', '4150', 209, 6, 7),
('287588597', '18754492 3 OE 4', '15335121085', '654558695', 'David', 'Simões', 'david.simões@exemplo.pt', '936565327', 'Avenida da Boavista', '144', '7T', '120', '4100', 209, 6, 8),
('245205885', '57231849 7 FM 2', '18830636974', '636944458', 'Eduarda', 'Marques', 'eduarda.marques@exemplo.pt', '911304909', 'Avenida da Liberdade', '210', '1F', '045', '1250', 124, 7, 9),
('297056335', '18022856 7 UU 6', '26593049763', '192418856', 'Elisa', 'Rodrigues', 'elisa.rodrigues@exemplo.pt', '964371807', 'Avenida Almirante Reis', '119', '8E', '010', '1000', 124, 8, 10),
('251597401', '73437278 7 UT 0', '16591110403', '305988907', 'Filipe', 'Martins', 'filipe.martins@exemplo.pt', '918471941', 'Avenida dos Aliados', '240', '2E', '100', '4000', 209, 4, 11),
('278114678', '35267351 6 NN 6', '16986146844', '704809635', 'Fábio', 'Neves', 'fábio.neves@exemplo.pt', '926275159', 'Avenida de Roma', '31', 'RC', '200', '1700', 124, 12, 12),
('274763992', '18713293 6 QO 9', '19420422271', '579906816', 'Gabriela', 'Lopes', 'gabriela.lopes@exemplo.pt', '969143387', 'Rua de Santa Catarina', '44', '3F', '300', '4000', 209, 5, 13),
('237395668', '59315956 5 VF 7', '21637818733', '774091686', 'Graça', 'Esteves', 'graça.esteves@exemplo.pt', '921010722', 'Avenida da Liberdade', '105', '5D', '045', '1250', 124, 7, 14),
('236355901', '43066934 0 ZV 8', '16019796298', '967238689', 'Hugo', 'Gonçalves', 'hugo.gonçalves@exemplo.pt', '966983827', 'Rua da Madalena', '33', '2E', '050', '1100', 124, 21, 15),
('228089000', '17975594 2 DX 8', '29086646065', '114356495', 'Hélio', 'Guerreiro', 'hélio.guerreiro@exemplo.pt', '967150753', 'Rua de Santa Catarina', '294', '2T', '300', '4000', 209, 5, 16),
('236508812', '85154981 4 WC 2', '18143323484', '313905160', 'Iara', 'Mestre', 'iara.mestre@exemplo.pt', '931795901', 'Avenida da Liberdade', '55', '2D', '045', '1250', 124, 7, 17),
('213176216', '91425868 3 LG 1', '28268102894', '858183201', 'Inês', 'Oliveira', 'inês.oliveira@exemplo.pt', '917709846', 'Estrada de Benfica', '251', '5F', '500', '1500', 124, 23, 18),
('234423247', '55497369 0 GS 7', '28055002500', '573245211', 'Jorge', 'Leal', 'jorge.leal@exemplo.pt', '919270283', 'Rua da Constituição', '251', '1D', '100', '4200', 209, 3, 19),
('285984496', '49603015 9 VB 9', '19538966861', '683721781', 'João', 'Pereira', 'joão.pereira@exemplo.pt', '918225455', 'Rua D. Manuel II', '100', 'RC', '321', '4050', 209, 4, 20),
('247734665', '29998156 0 UR 8', '14120702903', '672445628', 'Kátia', 'Almeida', 'kátia.almeida@exemplo.pt', '961137554', 'Rua do Almada', '154', '8T', '220', '4050', 209, 4, 21),
('271345598', '29438657 2 CC 8', '27557517880', '275498961', 'Lara', 'Batista', 'lara.batista@exemplo.pt', '918686851', 'Largo do Rato', '193', '6T', '200', '1250', 124, 7, 22),
('214352485', '47022903 2 DU 8', '29203707361', '544722219', 'Luís', 'Ribeiro', 'luís.ribeiro@exemplo.pt', '964670238', 'Avenida Almirante Reis', '40', '2E', '010', '1000', 124, 8, 23),
('238184854', '61210690 3 BP 9', '25069208496', '398821097', 'Marta', 'Pinto', 'marta.pinto@exemplo.pt', '967523375', 'Campo de Ourique', '145', '8T', '100', '1350', 124, 9, 24),
('235770582', '17288285 5 EM 1', '27262809327', '537763969', 'Mário', 'Antunes', 'mário.antunes@exemplo.pt', '964916088', 'Campo de Ourique', '58', '5E', '100', '1350', 124, 9, 25),
('285591757', '26372671 3 DS 7', '19852977363', '887894613', 'Nuno', 'Carvalho', 'nuno.carvalho@exemplo.pt', '917619190', 'Campo de Ourique', '50', '1F', '100', '1350', 124, 9, 26),
('276570417', '64304305 2 SV 0', '18280816665', '715027026', 'Nádia', 'Cardoso', 'nádia.cardoso@exemplo.pt', '932455752', 'Rua das Flores', '74', '8T', '400', '4050', 209, 4, 27),
('218109315', '76666111 5 ZI 1', '22992260951', '138058178', 'Olga', 'Teixeira', 'olga.teixeira@exemplo.pt', '932139922', 'Rua do Bom Sucesso', '47', '4T', '200', '4150', 209, 6, 28),
('225760348', '62138121 3 XJ 6', '15918279726', '110145636', 'Paula', 'Fidalgo', 'paula.fidalgo@exemplo.pt', '964082268', 'Avenida dos Aliados', '195', '5T', '100', '4000', 209, 4, 29),
('293417743', '51221436 4 OF 9', '28229460968', '877348564', 'Paulo', 'Mendes', 'paulo.mendes@exemplo.pt', '933318055', 'Estrada da Circunvalação', '194', '8D', '150', '4200', 209, 3, 30),
('284152971', '38249343 6 UQ 2', '17453504665', '709244638', 'Quevin', 'Fernandes', 'quevin.fernandes@exemplo.pt', '966349850', 'Rua Augusta', '47', '5D', '002', '1100', 124, 21, 31),
('298732856', '36263461 3 GL 2', '11752049973', '541264996', 'Rita', 'Moreira', 'rita.moreira@exemplo.pt', '913147263', 'Praça da Figueira', '229', '6D', '015', '1100', 124, 21, 32),
('297530189', '82526529 8 RZ 1', '13022645745', '606574084', 'Rui', 'Barros', 'rui.barros@exemplo.pt', '914215980', 'Rua de Cedofeita', '166', '4D', '300', '4050', 209, 4, 33),
('285387309', '93807130 7 EP 7', '17511252150', '292738741', 'Sara', 'Gomes', 'sara.gomes@exemplo.pt', '935582293', 'Rua Castilho', '140', '1E', '120', '1250', 124, 7, 34),
('272470977', '53278371 1 NO 8', '19338810298', '448446118', 'Sérgio', 'Nunes', 'sérgio.nunes@exemplo.pt', '925067942', 'Avenida da Boavista', '298', '7F', '450', '4050', 209, 4, 35),
('292374684', '90230262 9 PL 7', '12463251055', '134920986', 'Tiago', 'Pires', 'tiago.pires@exemplo.pt', '934831053', 'Avenida da Boavista', '234', '6E', '450', '4050', 209, 4, 36),
('267885116', '92649056 6 TZ 7', '13889183888', '687775981', 'Tânia', 'Sousa', 'tânia.sousa@exemplo.pt', '938322549', 'Rua da Constituição', '96', '5E', '100', '4200', 209, 3, 37),
('276371278', '89005153 3 UW 6', '26332163804', '323424013', 'Ulisses', 'Correia', 'ulisses.correia@exemplo.pt', '917275393', 'Rua Augusta', '107', '6E', '002', '1100', 124, 21, 38),
('293022827', '85349395 8 JU 5', '16663706587', '958336577', 'Ursula', 'Vaz', 'ursula.vaz@exemplo.pt', '965418696', 'Rua da Constituição', '206', '6E', '100', '4200', 209, 3, 39),
('288051991', '17550016 8 YH 0', '12169557747', '701676866', 'Vasco', 'Moura', 'vasco.moura@exemplo.pt', '922871602', 'Rua do Carmo', '265', '2D', '030', '1200', 124, 21, 40),
('289964077', '40747119 6 GO 3', '13989691426', '979218583', 'Vera', 'Lemos', 'vera.lemos@exemplo.pt', '914299786', 'Rua da Prata', '95', '8T', '001', '1100', 124, 21, 41),
('218085007', '67630750 4 IX 2', '19053460198', '859247556', 'Wanda', 'Sequeira', 'wanda.sequeira@exemplo.pt', '962703836', 'Estrada da Circunvalação', '2', '4D', '150', '4200', 209, 3, 42),
('294178077', '92411000 5 WP 8', '17618776855', '917305114', 'Wilson', 'Dias', 'wilson.dias@exemplo.pt', '917775652', 'Estrada de Benfica', '212', '2D', '500', '1500', 124, 23, 43),
('297262489', '51091891 6 FD 3', '11407231440', '819687546', 'Xana', 'Raposo', 'xana.raposo@exemplo.pt', '964882344', 'Avenida da Liberdade', '58', '1F', '045', '1250', 124, 7, 44),
('227344491', '73503226 7 ZI 0', '13390236144', '444006945', 'Xavier', 'Machado', 'xavier.machado@exemplo.pt', '912034180', 'Largo do Rato', '39', '5D', '200', '1250', 124, 7, 45),
('225815415', '69225696 5 AS 5', '13333978898', '758883746', 'Yara', 'Coelho', 'yara.coelho@exemplo.pt', '912249312', 'Rua da Prata', '273', '4T', '001', '1100', 124, 21, 46),
('245478296', '34116253 8 LR 8', '12276838240', '233592224', 'Yuri', 'Tavares', 'yuri.tavares@exemplo.pt', '921036769', 'Avenida da Boavista', '111', '7F', '250', '4100', 209, 2, 47),
('222731486', '66697799 3 HQ 1', '11717658881', '440323015', 'Zilda', 'Paiva', 'zilda.paiva@exemplo.pt', '929476131', 'Estrada de Benfica', '18', '4T', '500', '1500', 124, 23, 48),
('267492190', '73516586 9 NA 0', '18592618928', '131412926', 'Zé', 'Borges', 'zé.borges@exemplo.pt', '929268899', 'Estrada da Circunvalação', '236', '6T', '150', '4200', 209, 3, 49),
('274638338', '17669187 6 IR 9', '11659653030', '863068149', 'Óscar', 'Matias', 'óscar.matias@exemplo.pt', '937381052', 'Rua do Carmo', '168', '3E', '030', '1200', 124, 21, 50);


-- Popular a Tabela USER_TABLE

INSERT INTO USER_TABLE (username, password, nif) VALUES
-- GRUPO 1: APENAS CLIENTES (IDs serão gerados de 1 a 20)
('c.avieira', 'senha123', '215251531'),     -- Alice Vieira
('c.asilva', 'senha123', '287935755'),      -- Ana Silva
('c.bcunha', 'senha123', '274323329'),      -- Bernardo Cunha
('c.bsantos', 'senha123', '296212408'),     -- Bruno Santos
('c.cferreira', 'senha123', '263808498'),   -- Carla Ferreira
('c.crocha', 'senha123', '265053671'),      -- Célia Rocha
('c.dcosta', 'senha123', '224716247'),      -- Daniel Costa
('c.dsimoes', 'senha123', '287588597'),     -- David Simões
('c.emarques', 'senha123', '245205885'),    -- Eduarda Marques
('c.erodrigues', 'senha123', '297056335'),  -- Elisa Rodrigues
('c.fmartins', 'senha123', '251597401'),    -- Filipe Martins
('c.fneves', 'senha123', '278114678'),      -- Fábio Neves
('c.glopes', 'senha123', '274763992'),      -- Gabriela Lopes
('c.gesteves', 'senha123', '237395668'),    -- Graça Esteves
('c.hgoncalves', 'senha123', '236355901'),  -- Hugo Gonçalves
('c.hguerreiro', 'senha123', '228089000'),  -- Hélio Guerreiro
('c.imestre', 'senha123', '236508812'),     -- Iara Mestre
('c.ioliveira', 'senha123', '213176216'),   -- Inês Oliveira
('c.jleal', 'senha123', '234423247'),       -- Jorge Leal
('c.jpereira', 'senha123', '285984496'),    -- João Pereira

-- GRUPO 2: APENAS PRESTADORES (IDs serão gerados de 21 a 40)
('p.kalmeida', 'senha123', '247734665'),    -- Kátia Almeida
('p.lbatista', 'senha123', '271345598'),    -- Lara Batista
('p.lribeiro', 'senha123', '214352485'),    -- Luís Ribeiro
('p.mpinto', 'senha123', '238184854'),      -- Marta Pinto
('p.mantunes', 'senha123', '235770582'),    -- Mário Antunes
('p.ncarvalho', 'senha123', '285591757'),   -- Nuno Carvalho
('p.ncardoso', 'senha123', '276570417'),    -- Nádia Cardoso
('p.oteixeira', 'senha123', '218109315'),   -- Olga Teixeira
('p.pfidalgo', 'senha123', '225760348'),    -- Paula Fidalgo
('p.pmendes', 'senha123', '293417743'),     -- Paulo Mendes
('p.qfernandes', 'senha123', '284152971'),  -- Quevin Fernandes
('p.rmoreira', 'senha123', '298732856'),    -- Rita Moreira
('p.rbarros', 'senha123', '297530189'),     -- Rui Barros
('p.sgomes', 'senha123', '285387309'),      -- Sara Gomes
('p.snunes', 'senha123', '272470977'),      -- Sérgio Nunes
('p.tpires', 'senha123', '292374684'),      -- Tiago Pires
('p.tsousa', 'senha123', '267885116'),      -- Tânia Sousa
('p.ucorreia', 'senha123', '276371278'),    -- Ulisses Correia
('p.uvaz', 'senha123', '293022827'),        -- Ursula Vaz
('p.vmoura', 'senha123', '288051991'),      -- Vasco Moura

-- GRUPO 3 (PARTE A): CONTA CLIENTE - MISTOS (IDs serão gerados de 41 a 50)
('c.vlemos', 'senha123', '289964077'),      -- Vera Lemos (Perfil Cliente)
('c.wsequeira', 'senha123', '218085007'),   -- Wanda Sequeira (Perfil Cliente)
('c.wdias', 'senha123', '294178077'),       -- Wilson Dias (Perfil Cliente)
('c.xraposo', 'senha123', '297262489'),     -- Xana Raposo (Perfil Cliente)
('c.xmachado', 'senha123', '227344491'),    -- Xavier Machado (Perfil Cliente)
('c.ycoelho', 'senha123', '225815415'),     -- Yara Coelho (Perfil Cliente)
('c.ytavares', 'senha123', '245478296'),    -- Yuri Tavares (Perfil Cliente)
('c.zpaiva', 'senha123', '222731486'),      -- Zilda Paiva (Perfil Cliente)
('c.zborges', 'senha123', '267492190'),     -- Zé Borges (Perfil Cliente)
('c.omatias', 'senha123', '274638338'),     -- Óscar Matias (Perfil Cliente)

-- GRUPO 3 (PARTE B): CONTA PRESTADOR - MISTOS (IDs serão gerados de 51 a 60)
('p.vlemos', 'senha123', '289964077'),      -- Vera Lemos (Perfil Prestador)
('p.wsequeira', 'senha123', '218085007'),   -- Wanda Sequeira (Perfil Prestador)
('p.wdias', 'senha123', '294178077'),       -- Wilson Dias (Perfil Prestador)
('p.xraposo', 'senha123', '297262489'),     -- Xana Raposo (Perfil Prestador)
('p.xmachado', 'senha123', '227344491'),    -- Xavier Machado (Perfil Prestador)
('p.ycoelho', 'senha123', '225815415'),     -- Yara Coelho (Perfil Prestador)
('p.ytavares', 'senha123', '245478296'),    -- Yuri Tavares (Perfil Prestador)
('p.zpaiva', 'senha123', '222731486'),      -- Zilda Paiva (Perfil Prestador)
('p.zborges', 'senha123', '267492190'),     -- Zé Borges (Perfil Prestador)
('p.omatias', 'senha123', '274638338');     -- Óscar Matias (Perfil Prestador)

-- Popular a tabela prestador

INSERT INTO PRESTADOR (nif, preco_hora) VALUES
-- --- GRUPO 2: PRESTADORES EXCLUSIVOS (20 Pessoas) ---
('247734665', 35.00), -- Kátia Almeida (Serviço 1: Saúde - Consulta Geral)
('271345598', 25.00), -- Lara Batista (Serviço 2: Saúde - Enfermagem)
('214352485', 30.00), -- Luís Ribeiro (Serviço 3: Saúde - Terapias)
('238184854', 12.50), -- Marta Pinto (Serviço 4: Saúde - Apoio a Idosos)
('235770582', 18.00), -- Mário Antunes (Serviço 5: Convencional - Pintura)
('285591757', 45.00), -- Nuno Carvalho (Serviço 6: Convencional - Canalização)
('276570417', 40.00), -- Nádia Cardoso (Serviço 7: Convencional - Eletricidade)
('218109315', 25.00), -- Olga Teixeira (Serviço 8: Convencional - Carpintaria)
('225760348', 20.00), -- Paula Fidalgo (Serviço 9: Manutenção - Reparação Doméstica)
('293417743', 30.00), -- Paulo Mendes (Serviço 10: Manutenção - Eletrodomésticos)
('284152971', 15.00), -- Quevin Fernandes (Serviço 11: Manutenção - Jardinagem)
('298732856', 35.00), -- Rita Moreira (Serviço 12: Automóvel - Manutenção)
('297530189', 15.00), -- Rui Barros (Serviço 13: Automóvel - Limpeza)
('285387309', 50.00), -- Sara Gomes (Serviço 14: Automóvel - Emergência/Reboque)
('272470977', 10.00), -- Sérgio Nunes (Serviço 15: Higiene - Limpeza Doméstica)
('292374684', 25.00), -- Tiago Pires (Serviço 16: Higiene - Desinfeção)
('267885116', 10.00), -- Tânia Sousa (Serviço 17: Apoio Pessoal - Acompanhamento)
('276371278', 8.50),  -- Ulisses Correia (Serviço 18: Apoio Pessoal - Entregas)
('293022827', 40.00), -- Ursula Vaz (Serviço 19: Bem-Estar - Massagens)
('288051991', 25.00), -- Vasco Moura (Serviço 20: Bem-Estar - Estética ao Domicílio)

-- --- GRUPO 3: PRESTADORES MISTOS (10 Pessoas) ---
('289964077', 11.00), -- Vera Lemos (Serviço 15: Higiene - Limpeza Doméstica)
('218085007', 13.00), -- Wanda Sequeira (Serviço 4: Saúde - Apoio a Idosos)
('294178077', 16.00), -- Wilson Dias (Serviço 11: Manutenção - Jardinagem)
('297262489', 30.00), -- Xana Raposo (Serviço 20: Bem-Estar - Estética ao Domicílio)
('227344491', 20.00), -- Xavier Machado (Serviço 5: Convencional - Pintura)
('225815415', 45.00), -- Yara Coelho (Serviço 19: Bem-Estar - Massagens)
('245478296', 22.00), -- Yuri Tavares (Serviço 9: Manutenção - Reparação Doméstica)
('222731486', 28.00), -- Zilda Paiva (Serviço 2: Saúde - Enfermagem)
('267492190', 42.00), -- Zé Borges (Serviço 6: Convencional - Canalização)
('274638338', 38.00); -- Óscar Matias (Serviço 7: Convencional - Eletricidade)

UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Canalizador' WHERE nif = '214352485';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Canalizador' WHERE nif = '297262489';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Técnico de Limpezas/Higiene' WHERE nif = '218085007';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Técnico de Limpezas/Higiene' WHERE nif = '284152971';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Técnico de Limpezas/Higiene' WHERE nif = '276570417';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Eletricista' WHERE nif = '218109315';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Eletricista' WHERE nif = '289964077';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Pintor' WHERE nif = '222731486';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Pintor' WHERE nif = '294178077';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Terapeuta' WHERE nif = '225815415';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Terapeuta' WHERE nif = '293417743';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Reparador Doméstico' WHERE nif = '225760348';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Reparador Doméstico' WHERE nif = '298732856';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Carpinteiro/Montador' WHERE nif = '227344491';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Carpinteiro/Montador' WHERE nif = '285387309';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Jardineiro' WHERE nif = '235770582';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Jardineiro' WHERE nif = '293022827';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Técnico de Eletrodomésticos' WHERE nif = '245478296';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Técnico de Eletrodomésticos' WHERE nif = '297530189';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Massagista' WHERE nif = '247734665';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Enfermeiro/a' WHERE nif = '267492190';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Apoio Geral/Entregador' WHERE nif = '267885116';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Apoio Geral/Entregador' WHERE nif = '276371278';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Apoio Geral/Entregador' WHERE nif = '288051991';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Mecânico Auto/Técnico' WHERE nif = '271345598';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Mecânico Auto/Técnico' WHERE nif = '285591757';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Apoio em Saúde' WHERE nif = '272470977';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Apoio em Saúde' WHERE nif = '238184854';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Esteticista' WHERE nif = '274638338';
UPDATE lassunca_BDDg06.PRESTADOR SET titulo = 'Limpeza Auto' WHERE nif = '292374684';


-- Popular a Tabela CLIENTE

INSERT INTO CLIENTE (nif, data_nascimento) VALUES
-- --- GRUPO 1: CLIENTES EXCLUSIVOS (20 Pessoas) ---
('215251531', '1985-03-12'), -- Alice Vieira
('287935755', '1990-07-22'), -- Ana Silva
('274323329', '1978-01-15'), -- Bernardo Cunha
('296212408', '1995-11-30'), -- Bruno Santos
('263808498', '1982-05-14'), -- Carla Ferreira
('265053671', '1988-09-09'), -- Célia Rocha
('224716247', '1975-12-25'), -- Daniel Costa
('287588597', '1992-04-04'), -- David Simões
('245205885', '1980-08-18'), -- Eduarda Marques
('297056335', '1999-02-27'), -- Elisa Rodrigues
('251597401', '1986-06-10'), -- Filipe Martins
('278114678', '1993-10-21'), -- Fábio Neves
('274763992', '1979-03-03'), -- Gabriela Lopes
('237395668', '1968-11-12'), -- Graça Esteves
('236355901', '1996-01-29'), -- Hugo Gonçalves
('228089000', '1973-07-16'), -- Hélio Guerreiro
('236508812', '2001-05-05'), -- Iara Mestre
('213176216', '1984-09-23'), -- Inês Oliveira
('234423247', '1970-12-08'), -- Jorge Leal
('285984496', '1991-04-19'), -- João Pereira

-- --- GRUPO 3: CLIENTES MISTOS (10 Pessoas - Também são prestadores) ---
('289964077', '1983-02-14'), -- Vera Lemos
('218085007', '1965-06-30'), -- Wanda Sequeira
('294178077', '1994-08-08'), -- Wilson Dias
('297262489', '1997-12-12'), -- Xana Raposo
('227344491', '1989-10-01'), -- Xavier Machado
('225815415', '1990-05-25'), -- Yara Coelho
('245478296', '1981-03-17'), -- Yuri Tavares
('222731486', '1976-07-28'), -- Zilda Paiva
('267492190', '1987-11-04'), -- Zé Borges
('274638338', '1998-09-20'); -- Óscar Matias

-- Popular a tabela SEGURO

INSERT INTO SEGURO (nif, nipc, numero_apolice, data_validade, tipo_seguro) VALUES
-- --- CLIENTES DO GRUPO 1 (EXCLUSIVOS) ---

-- Alice Vieira: Tem Saúde e Automóvel
('215251531', '501234780', 'AP-SAUDE-21525', '2026-05-20', 'Seguro de Saúde'), -- Seguros Saúde & Vida
('215251531', '506441220', 'AP-AUTO-21525', '2025-11-15', 'Seguro Automóvel'),   -- Vectra Seguros Automóvel

-- Ana Silva: Tem Seguro de Casa
('287935755', '514223987', 'AP-CASA-28793', '2026-01-10', 'Multiriscos Habitação'), -- HomeShield Seguros

-- Bernardo Cunha: Tem Seguro de Vida
('274323329', '518664902', 'AP-VIDA-27432', '2027-03-30', 'Seguro de Vida'), -- EuroSafe Seguros

-- Bruno Santos: Tem Automóvel
('296212408', '515778012', 'AP-AUTO-29621', '2025-08-05', 'Seguro Automóvel'), -- AutoDrive Seguros

-- Célia Rocha: Tem Saúde e Dentário (Múltiplos)
('265053671', '517908201', 'AP-SAUDE-26505', '2026-09-12', 'Seguro de Saúde'), -- Vitalis Saúde
('265053671', '505873120', 'AP-DENT-26505', '2025-12-01', 'Estomatologia'),    -- DentalSeguro Nacional

-- Daniel Costa: Tem Seguro da Casa
('224716247', '504998320', 'AP-CASA-22471', '2026-06-22', 'Multiriscos Habitação'), -- ProtegeSeg Casa

-- Eduarda Marques: Tem Seguro de Acidentes Pessoais
('245205885', '503112900', 'AP-ACID-24520', '2025-10-30', 'Acidentes Pessoais'), -- Atlas Assurance

-- Filipe Martins: Tem Automóvel
('251597401', '509321775', 'AP-AUTO-25159', '2025-07-14', 'Seguro Automóvel'), -- Camião & Carro

-- Hélio Guerreiro: Cliente precavido (3 Seguros: Saúde, Auto, Casa)
('228089000', '510782030', 'AP-SAUDE-22808', '2026-02-28', 'Seguro de Saúde'), -- HealthLife
('228089000', '515778012', 'AP-AUTO-22808', '2025-05-18', 'Seguro Automóvel'), -- AutoDrive
('228089000', '514223987', 'AP-CASA-22808', '2026-11-11', 'Multiriscos Habitação'), -- HomeShield

-- Inês Oliveira: Tem Dentário
('213176216', '516334590', 'AP-DENT-21317', '2025-09-09', 'Estomatologia'), -- Clinident

-- Jorge Leal: Tem Seguro de Responsabilidade Civil
('234423247', '502987654', 'AP-RC-23442', '2026-04-01', 'Responsabilidade Civil'), -- Lusitana

-- João Pereira: Tem Automóvel
('285984496', '506441220', 'AP-AUTO-28598', '2025-12-25', 'Seguro Automóvel'), -- Vectra Seguros

-- --- CLIENTES DO GRUPO 3 (MISTOS - Também são Prestadores mas aqui agem como Clientes) ---

-- Vera Lemos: Tem Saúde
('289964077', '510782030', 'AP-SAUDE-28996', '2026-08-20', 'Seguro de Saúde'), -- HealthLife

-- Wanda Sequeira: Tem Casa
('218085007', '513442119', 'AP-CASA-21808', '2026-01-30', 'Recheio Habitação'), -- Protezeta

-- Xana Raposo: Tem Automóvel e Saúde
('297262489', '515778012', 'AP-AUTO-29726', '2025-10-10', 'Seguro Automóvel'), -- AutoDrive
('297262489', '517908201', 'AP-SAUDE-29726', '2026-03-15', 'Seguro de Saúde'), -- Vitalis Saúde

-- Xavier Machado: Tem Seguro de Trabalho (pois também é prestador)
('227344491', '507665890', 'AP-TRAB-22734', '2025-12-31', 'Acidentes de Trabalho'), -- GlobalProtect

-- Yara Coelho: Tem Dentário
('225815415', '505873120', 'AP-DENT-22581', '2025-06-06', 'Estomatologia'), -- DentalSeguro

-- Zé Borges: Tem Automóvel
('267492190', '509321775', 'AP-AUTO-26749', '2025-04-25', 'Seguro Moto'); -- Camião & Carro


-- Popular a tabela CERTIFICADO

-- NIF | Preço Hora | Foco do Certificado
INSERT INTO CERTIFICADO (nif, url_imagem, designacao) VALUES 
('214352485', 'http://docs.servicos.pt/214352485/cert_canalizacao.pdf', 'Licença Profissional de Canalização'), -- 30.00 | Convencional: Canalização
('218085007', 'http://docs.servicos.pt/218085007/cert_limpeza.pdf', 'Certificado de Limpeza Doméstica Profissional'), -- 13.00 | Higiene: Limpeza Doméstica
('218109315', 'http://docs.servicos.pt/218109315/cert_eletricista.pdf', 'Certificação Eletricista Nível II (Baixa Tensão)'), -- 25.00 | Convencional: Eletricidade
('222731486', 'http://docs.servicos.pt/222731486/cert_pintura.pdf', 'Certificado de Pintor de Interiores e Exteriores'), -- 28.00 | Convencional: Pintura
('225760348', 'http://docs.servicos.pt/225760348/cert_reparacao_dom.pdf', 'Certificação em Reparação Doméstica Básica'), -- 20.00 | Manutenção: Reparação Doméstica
('225815415', 'http://docs.servicos.pt/225815415/cert_terapeuta.pdf', 'Cédula Profissional de Terapeuta Ocupacional'), -- 45.00 | Saúde: Terapias
('227344491', 'http://docs.servicos.pt/227344491/cert_carpintaria.pdf', 'Certificado de Carpintaria Geral'), -- 20.00 | Convencional: Carpintaria
('235770582', 'http://docs.servicos.pt/235770582/cert_jardinagem.pdf', 'Certificado de Jardineiro e Paisagismo'), -- 18.00 | Manutenção: Jardinagem
('238184854', 'http://docs.servicos.pt/238184854/cert_apoio_idosos.pdf', 'Formação em Apoio Geriátrico e a Idosos'), -- 12.50 | Saúde: Apoio a Idosos
('245478296', 'http://docs.servicos.pt/245478296/cert_eletrodom.pdf', 'Certificação em Reparação de Eletrodomésticos'), -- 22.00 | Manutenção: Eletrodomésticos
('247734665', 'http://docs.servicos.pt/247734665/cert_massagens.pdf', 'Certificação Profissional de Massagista'), -- 35.00 | Bem-Estar: Massagens
('267492190', 'http://docs.servicos.pt/267492190/cert_enfermagem.pdf', 'Cédula Profissional de Enfermeiro/a'), -- 42.00 | Saúde: Enfermagem
('267885116', 'http://docs.servicos.pt/267885116/cert_id_valida.png', 'Documento de Identificação Válido (Serviços Gerais)'), -- 10.00 | Vários (Apoio Pessoal: Acompanhamento)
('271345598', 'http://docs.servicos.pt/271345598/cert_auto_m.pdf', 'Certificação em Manutenção e Reparação Automóvel'), -- 25.00 | Automóvel: Carro – Manutenção
('272470977', 'http://docs.servicos.pt/272470977/cert_primeiros_s.pdf', 'Formação Avançada em Primeiros Socorros'), -- 10.00 | Saúde: Saúde (Geral)
('274638338', 'http://docs.servicos.pt/274638338/cert_estetica.pdf', 'Licença Profissional de Estética ao Domicílio'), -- 38.00 | Bem-Estar: Estética ao Domicílio
('276371278', 'http://docs.servicos.pt/276371278/cert_carta_b.pdf', 'Carta de Condução Categoria B'), -- 8.50 | Apoio Pessoal: Entregas ao Domicílio / Automóvel: Emergência
('276570417', 'http://docs.servicos.pt/276570417/cert_desinfecao.pdf', 'Certificação em Técnicas de Desinfeção Hospitalar'), -- 40.00 | Higiene: Desinfeção
('284152971', 'http://docs.servicos.pt/284152971/cert_limpeza_prof.pdf', 'Certificado de Limpeza de Fim de Obra e Profissional'), -- 15.00 | Higiene: Limpeza Doméstica
('285387309', 'http://docs.servicos.pt/285387309/cert_carp_moveis.pdf', 'Certificação de Montagem e Reparação de Mobiliário'), -- 50.00 | Convencional: Carpintaria
('285591757', 'http://docs.servicos.pt/285591757/cert_emerg_auto.pdf', 'Certificação em Resgate e Emergência Automóvel'), -- 45.00 | Automóvel: Carro – Emergência
('288051991', 'http://docs.servicos.pt/288051991/cert_apoio_geral.pdf', 'Formação em Apoio e Acompanhamento Pessoal'), -- 25.00 | Apoio Pessoal: Acompanhamento
('289964077', 'http://docs.servicos.pt/289964077/cert_eletrica_dom.pdf', 'Certificado de Reparações Elétricas Domésticas'), -- 11.00 | Convencional: Eletricidade
('292374684', 'http://docs.servicos.pt/292374684/cert_car_limp.pdf', 'Certificação em Técnicas de Limpeza Automóvel Avançada'), -- 25.00 | Automóvel: Carro – Limpeza
('293022827', 'http://docs.servicos.pt/293022827/cert_jardinagem_ii.pdf', 'Licença para Manutenção de Árvores e Grandes Jardins'), -- 40.00 | Manutenção: Jardinagem
('293417743', 'http://docs.servicos.pt/293417743/cert_terapia_ii.pdf', 'Cédula Profissional de Fisioterapeuta'), -- 30.00 | Saúde: Terapias
('294178077', 'http://docs.servicos.pt/294178077/cert_pintura_ii.pdf', 'Certificação de Pintura Especializada e Acabamentos'), -- 16.00 | Convencional: Pintura
('297262489', 'http://docs.servicos.pt/297262489/cert_canalizacao_ii.pdf', 'Certificação em Desentupimentos e Inspeção de Esgotos'), -- 30.00 | Convencional: Canalização
('297530189', 'http://docs.servicos.pt/297530189/cert_eletrodom_ii.pdf', 'Certificado de Reparação de Máquinas de Lavar e Secar'), -- 15.00 | Manutenção: Eletrodomésticos
('298732856', 'http://docs.servicos.pt/298732856/cert_reparacao_ii.pdf', 'Formação Avançada em Reparação de Estores e Fechaduras'); -- 35.00 | Manutenção: Reparação Doméstica

-- Popular a Tabela SERVICO

-- TABELA SERVICO
-- id_servico é AUTO_INCREMENT, data_aquisicao, IVA, nif_prestador, nif_cliente, id_tipo_servico

INSERT INTO SERVICO (data_aquisicao, IVA, nif_prestador, nif_cliente, id_tipo_servico) VALUES 
-- SERVIÇOS DE SAÚDE (IVA = 0)
('2023-01-10', 0, '267492190', '213176216', 2),  -- Enfermagem (267492190 é Enfermeiro)
('2023-03-25', 0, '225815415', '215251531', 3),  -- Terapias (225815415 é Terapeuta)
('2023-05-15', 0, '238184854', '224716247', 4),  -- Apoio a Idosos (238184854 Formação Idosos)
('2023-07-20', 0, '272470977', '228089000', 1),  -- Saúde Geral (272470977 Primeiros Socorros)
('2023-09-05', 0, '293417743', '234423247', 3),  -- Terapias (293417743 é Fisioterapeuta)
('2023-11-20', 0, '267492190', '236355901', 2),
('2024-01-01', 0, '238184854', '236508812', 4),
('2024-03-12', 0, '293417743', '237395668', 3),
('2024-05-30', 0, '225815415', '245205885', 3),
('2024-07-19', 0, '272470977', '251597401', 1),

-- SERVIÇOS CONVENCIONAIS (IVA = 23)
('2023-02-05', 23, '222731486', '263808498', 5),  -- Pintura (222731486 Pintor)
('2023-04-18', 23, '214352485', '265053671', 6),  -- Canalização (214352485 Licença Canaliz.)
('2023-06-02', 23, '218109315', '274323329', 7),  -- Eletricidade (218109315 Cert. Eletricista)
('2023-08-08', 23, '227344491', '274763992', 8),  -- Carpintaria (227344491 Cert. Carpintaria)
('2023-10-25', 23, '294178077', '278114678', 5),  -- Pintura (294178077 Pintura Especializada)
('2023-12-19', 23, '285387309', '285984496', 8),  -- Carpintaria (285387309 Cert. Montagem Mob.)
('2024-02-29', 23, '289964077', '287588597', 7),  -- Eletricidade (289964077 Reparações Elétricas)
('2024-04-01', 23, '297262489', '287935755', 6),  -- Canalização (297262489 Cert. Desentupimentos)
('2024-06-16', 23, '222731486', '296212408', 5),
('2024-08-28', 23, '227344491', '297056335', 8),

-- SERVIÇOS DE MANUTENÇÃO (IVA = 23)
('2023-03-05', 23, '225760348', '215251531', 9),  -- Reparação Doméstica (225760348 Cert. Reparação Básica)
('2023-05-22', 23, '245478296', '224716247', 10), -- Eletrodomésticos (245478296 Reparação Eletrodom.)
('2023-07-14', 23, '235770582', '228089000', 11), -- Jardinagem (235770582 Cert. Jardineiro)
('2023-09-08', 23, '298732856', '234423247', 9),  -- Reparação Doméstica (298732856 Reparação Estores)
('2023-11-03', 23, '297530189', '236355901', 10), -- Eletrodomésticos (297530189 Reparação Máqs. Lavar)
('2024-01-28', 23, '293022827', '245205885', 11), -- Jardinagem (293022827 Licença Manut. Árvores)
('2024-03-19', 23, '225760348', '251597401', 9),
('2024-05-07', 23, '245478296', '263808498', 10),

-- SERVIÇOS AUTOMÓVEL (IVA = 23)
('2023-06-10', 23, '271345598', '265053671', 12), -- Carro – Manutenção (271345598 Cert. Manut. Auto)
('2023-08-20', 23, '292374684', '274323329', 13), -- Carro – Limpeza (292374684 Cert. Limpeza Auto)
('2023-10-01', 23, '285591757', '278114678', 14), -- Carro – Emergência (285591757 Cert. Emergência)
('2023-12-05', 23, '276371278', '285984496', 14), -- Carro – Emergência (276371278 Carta B)
('2024-02-15', 23, '271345598', '287588597', 12),
('2024-04-20', 23, '292374684', '287935755', 13),

-- SERVIÇOS DE HIGIENE (IVA = 23)
('2023-07-01', 23, '218085007', '296212408', 15), -- Limpeza Doméstica (218085007 Cert. Limpeza Dom.)
('2023-09-15', 23, '276570417', '297056335', 16), -- Desinfeção (276570417 Cert. Desinfeção Hosp.)
('2023-11-09', 23, '284152971', '213176216', 15), -- Limpeza Doméstica (284152971 Cert. Limpeza Fim Obra)
('2024-01-22', 23, '267885116', '215251531', 15), -- Limpeza Doméstica (267885116 ID Válido)

-- SERVIÇOS DE APOIO PESSOAL (IVA = 23)
('2023-05-01', 23, '288051991', '224716247', 17), -- Acompanhamento (288051991 Formação Apoio)
('2023-08-10', 23, '276371278', '228089000', 18), -- Entregas (276371278 Carta B)
('2023-10-18', 23, '267885116', '234423247', 17),
('2024-03-08', 23, '288051991', '236355901', 17),

-- SERVIÇOS DE BEM-ESTAR (IVA = 23)
('2023-04-25', 23, '247734665', '236508812', 19), -- Massagens (247734665 Cert. Massagista)
('2023-09-22', 23, '274638338', '237395668', 20), -- Estética (274638338 Licença Estética)
('2024-02-01', 23, '247734665', '245205885', 19),
('2024-05-18', 23, '274638338', '251597401', 20),

-- REGISTOS DE 2025 (Foco em manter a coerência)
('2025-01-15', 23, '214352485', '265053671', 6),
('2025-03-01', 23, '218109315', '274323329', 7),
('2025-05-20', 23, '298732856', '278114678', 9),
('2025-07-05', 23, '293022827', '285984496', 11),
('2025-09-10', 23, '271345598', '287588597', 12),
('2025-11-30', 23, '276570417', '287935755', 16);

-- *** INSERÇÃO DE DADOS PARA TESTAR Q5 (USANDO IDS EXPLÍCITOS) ***

-- Serviço Rápido (3.0 horas)
INSERT INTO SERVICO (data_aquisicao, IVA, nif_prestador, nif_cliente, id_tipo_servico) VALUES 
('2024-10-05', 23, '222731486', '215251531', 5);

-- : Duração de 3.0 horas
INSERT INTO TAREFAS (id_servico, data_inicio, data_fim, designacao) VALUES
(56, '2024-10-05 09:00:00', '2024-10-05 12:00:00', 'Pintura de um quarto de 12m2 com preparação de superfície');

-- Serviço Lento (5.5 horas)
INSERT INTO SERVICO (data_aquisicao, IVA, nif_prestador, nif_cliente, id_tipo_servico) VALUES 
('2024-10-06', 23, '294178077', '274323329', 5);

-- Tarefa 1001: Duração de 5.5 horas
INSERT INTO TAREFAS (id_servico, data_inicio, data_fim, designacao) VALUES
(58, '2024-10-06 09:00:00', '2024-10-06 14:30:00', 'Pintura de um quarto de 12m2 com preparação de superfície');


-- Populate tabela TAREFAS

INSERT INTO TAREFAS (id_servico, data_inicio, data_fim, preco_hora_aplicado, designacao) VALUES 
/* --- SERVIÇOS 1 a 10 (1 ou 2 tarefas) --- */
/* Serviço 1: Enfermagem (267492190 - Preço Antigo: 40.00) */
(1, '2023-01-10 10:00:00', '2023-01-10 11:30:00', 40.00, 'Administração de medicação intravenosa e monitorização'),
(1, '2023-01-10 11:30:00', '2023-01-10 12:00:00', 40.00, 'Registo de sinais vitais e relatório de acompanhamento'),

/* Serviço 2: Terapias (225815415 - 45.00) */
(2, '2023-03-25 14:00:00', '2023-03-25 15:00:00', 45.00, 'Sessão de terapia ocupacional para coordenação motora'),

/* Serviço 3: Apoio a Idosos (238184854 - Preço Antigo: 11.50) */
(3, '2023-05-15 09:00:00', '2023-05-15 13:00:00', 11.50, 'Ajuda na higiene pessoal, refeição e medicação matinal'),

/* Serviço 4: Saúde Geral (272470977 - 10.00) */
(4, '2023-07-20 16:30:00', '2023-07-20 17:30:00', 10.00, 'Avaliação e administração de Primeiros Socorros por queimadura ligeira'),

/* Serviço 5: Terapias (293417743 - 30.00) */
(5, '2023-09-05 11:00:00', '2023-09-05 12:30:00', 30.00, 'Sessão de fisioterapia (Reabilitação pós-operatória)'),

/* Serviço 6: Enfermagem (267492190 - 40.00) */
(6, '2023-11-20 08:00:00', '2023-11-20 08:45:00', 40.00, 'Troca e limpeza de penso complexo'),

/* Serviço 7: Pintura (222731486 - Preço Antigo: 27.00) */
(7, '2024-01-01 09:00:00', '2024-01-01 13:00:00', 27.00, 'Preparação e proteção da área, aplicação da primeira demão'),
(7, '2024-01-01 14:00:00', '2024-01-01 18:00:00', 27.00, 'Aplicação da segunda demão e limpeza final do local'),

/* Serviço 8: Canalização (214352485 - 30.00) */
(8, '2024-03-12 15:30:00', '2024-03-12 17:00:00', 30.00, 'Diagnóstico e reparação de fuga em cano da cozinha'),

/* Serviço 9: Eletricidade (218109315 - 25.00) */
(9, '2024-04-01 09:30:00', '2024-04-01 11:30:00', 25.00, 'Instalação de novo ponto de luz e tomada na divisão'),

/* Serviço 10: Carpintaria (227344491 - 20.00) */
(10, '2024-06-16 10:00:00', '2024-06-16 16:00:00', 20.00, 'Montagem de roupeiro embutido e ajustes de portas'),


/* --- SERVIÇOS 11 a 20 --- */
/* Serviço 11: Carpintaria (285387309 - 50.00) */
(11, '2023-08-08 14:00:00', '2023-08-08 17:00:00', 50.00, 'Montagem de painéis laterais de roupeiro embutido'),

/* Serviço 12: Pintura (294178077 - 16.00) */
(12, '2023-10-25 09:00:00', '2023-10-25 12:00:00', 16.00, 'Lixagem, reparação de fissuras e aplicação de primário'),
(12, '2023-10-25 14:00:00', '2023-10-25 17:00:00', 16.00, 'Aplicação de primeira e segunda camada de tinta especial'),

/* Serviço 13: Carpintaria (285387309 - 50.00) */
(13, '2023-12-19 10:00:00', '2023-12-19 14:00:00', 50.00, 'Instalação de pavimento flutuante (4h)'),

/* Serviço 14: Eletricidade (289964077 - Preço Antigo: 10.00) */
(14, '2024-02-29 17:00:00', '2024-02-29 18:30:00', 10.00, 'Substituição de disjuntor e diagnóstico de curto-circuito'),

/* Serviço 15: Canalização (297262489 - 30.00) */
(15, '2024-04-01 13:00:00', '2024-04-01 15:00:00', 30.00, 'Desentupimento de esgoto principal com sonda de inspeção'),

/* Serviço 16: Pintura (222731486 - 28.00) */
(16, '2024-06-16 15:00:00', '2024-06-16 18:00:00', 28.00, 'Pintura de teto da sala e corredor (duas demãos)'),

/* Serviço 17: Apoio a Idosos (238184854 - 12.50) */
(17, '2024-07-19 09:30:00', '2024-07-19 12:30:00', 12.50, 'Acompanhamento do utente, apoio na mobilidade e medição de glicemia'),

/* Serviço 18: Pintura (294178077 - 16.00) */
(18, '2024-08-28 10:00:00', '2024-08-28 15:00:00', 16.00, 'Pintura de exterior e vedação (aplicação de tinta de exterior)'),

/* Serviço 19: Reparação Doméstica (225760348 - Preço Antigo: 18.50) */
(19, '2023-03-05 15:00:00', '2023-03-05 16:30:00', 18.50, 'Ajuste e lubrificação de porta de correr encravada'),

/* Serviço 20: Eletrodomésticos (245478296 - Preço Antigo: 20.00) */
(20, '2023-05-22 10:30:00', '2023-05-22 12:00:00', 20.00, 'Diagnóstico de avaria em máquina de lavar roupa (código de erro)'),
(20, '2023-05-22 14:00:00', '2023-05-22 16:00:00', 20.00, 'Substituição de resistência avariada e teste de funcionamento'),


/* --- SERVIÇOS 21 a 30 --- */
/* Serviço 21: Jardinagem (235770582 - 18.00) */
(21, '2023-07-14 08:30:00', '2023-07-14 12:30:00', 18.00, 'Corte de relva, aparo de sebes e recolha de lixo vegetal'),

/* Serviço 22: Reparação Doméstica (298732856 - 35.00) */
(22, '2023-09-08 11:00:00', '2023-09-08 12:00:00', 35.00, 'Reparação e troca de motor de estore elétrico'),

/* Serviço 23: Eletrodomésticos (297530189 - 15.00) */
(23, '2023-11-03 14:30:00', '2023-11-03 16:30:00', 15.00, 'Substituição de bomba de drenagem da máquina de secar'),

/* Serviço 24: Jardinagem (293022827 - 40.00) */
(24, '2024-01-28 08:00:00', '2024-01-28 17:00:00', 40.00, 'Poda de árvore de médio porte, limpeza e remoção de resíduos'),

/* Serviço 25: Reparação Doméstica (225760348 - 20.00) */
(25, '2024-03-19 14:00:00', '2024-03-19 15:30:00', 20.00, 'Fixação de prateleiras e reparação de calha de gaveta'),

/* Serviço 26: Eletrodomésticos (245478296 - 22.00) */
(26, '2024-05-07 11:00:00', '2024-05-07 13:00:00', 22.00, 'Diagnóstico de avaria em forno e troca de termóstato'),

/* Serviço 27: Carro – Manutenção (271345598 - Preço Antigo: 23.00) */
(27, '2023-06-10 09:00:00', '2023-06-10 11:30:00', 23.00, 'Mudança de óleo, filtro de óleo e filtro de ar'),

/* Serviço 28: Carro – Limpeza (292374684 - 25.00) */
(28, '2023-08-20 14:30:00', '2023-08-20 17:30:00', 25.00, 'Lavagem interior e exterior completa com aspiração e tratamento de estofos'),

/* Serviço 29: Carro – Emergência (285591757 - 45.00) */
(29, '2023-10-01 20:00:00', '2023-10-01 21:00:00', 45.00, 'Reboque do veículo após acidente ligeiro'),

/* Serviço 30: Carro – Emergência (276371278 - Preço Antigo: 8.00) */
(30, '2023-12-05 18:00:00', '2023-12-05 18:45:00', 8.00, 'Diagnóstico e substituição de bateria avariada'),


/* --- SERVIÇOS 31 a 40 --- */
/* Serviço 31: Carro – Manutenção (271345598 - 25.00) */
(31, '2024-02-15 10:00:00', '2024-02-15 12:00:00', 25.00, 'Substituição de pastilhas de travão e inspeção dos discos'),

/* Serviço 32: Carro – Limpeza (292374684 - 25.00) */
(32, '2024-04-20 13:00:00', '2024-04-20 16:00:00', 25.00, 'Polimento da carroçaria e aplicação de cera protetora'),

/* Serviço 33: Limpeza Doméstica (218085007 - Preço Antigo: 12.00) */
(33, '2023-07-01 09:00:00', '2023-07-01 13:00:00', 12.00, 'Limpeza geral semanal da casa (4 horas)'),

/* Serviço 34: Desinfeção (276570417 - Preço Antigo: 38.00) */
(34, '2023-09-15 15:00:00', '2023-09-15 17:00:00', 38.00, 'Sanitização e desinfeção de escritório com produto hospitalar'),

/* Serviço 35: Limpeza Doméstica (284152971 - 15.00) */
(35, '2023-11-09 10:00:00', '2023-11-09 15:00:00', 15.00, 'Limpeza profunda pós-obra em apartamento (5 horas)'),

/* Serviço 36: Limpeza Doméstica (267885116 - Preço Antigo: 9.00) */
(36, '2024-01-22 14:00:00', '2024-01-22 16:30:00', 9.00, 'Serviço de Limpeza e Passagem a Ferro (2,5 horas)'),

/* Serviço 37: Acompanhamento (288051991 - Preço Antigo: 23.50) */
(37, '2023-05-01 14:00:00', '2023-05-01 17:00:00', 23.50, 'Acompanhamento em atividades recreativas e apoio na organização'),

/* Serviço 38: Entregas (276371278 - 8.50) */
(38, '2023-08-10 10:00:00', '2023-08-10 11:00:00', 8.50, 'Entrega de documentos urgentes (Centro da cidade)'),
(38, '2023-08-10 11:00:00', '2023-08-10 12:30:00', 8.50, 'Recolha de compras de supermercado e entrega no domicílio'),

/* Serviço 39: Acompanhamento (267885116 - 10.00) */
(39, '2023-10-18 16:00:00', '2023-10-18 18:00:00', 10.00, 'Apoio em tarefas administrativas e organização de arquivo'),

/* Serviço 40: Acompanhamento (288051991 - 25.00) */
(40, '2024-03-08 09:00:00', '2024-03-08 12:00:00', 25.00, 'Acompanhamento e transporte para consulta médica no hospital'),


/* --- SERVIÇOS 41 a 50 --- */
/* Serviço 41: Massagens (247734665 - Preço Antigo: 33.00) */
(41, '2023-04-25 18:00:00', '2023-04-25 19:30:00', 33.00, 'Sessão de massagem de relaxamento e aromaterapia (90 min)'),

/* Serviço 42: Estética (274638338 - Preço Antigo: 36.00) */
(42, '2023-09-22 14:00:00', '2023-09-22 16:00:00', 36.00, 'Serviço de Manicure/Pedicure e Aplicação de Verniz Gel'),

/* Serviço 43: Massagens (247734665 - 35.00) */
(43, '2024-02-01 19:00:00', '2024-02-01 20:30:00', 35.00, 'Massagem desportiva para recuperação muscular (90 min)'),

/* Serviço 44: Estética (274638338 - 38.00) */
(44, '2024-05-18 11:00:00', '2024-05-18 13:00:00', 38.00, 'Maquilhagem profissional para casamento e aconselhamento'),

/* Serviço 45: Canalização (214352485 - 30.00) */
(45, '2025-01-15 10:30:00', '2025-01-15 12:00:00', 30.00, 'Remoção da torneira antiga e instalação da nova (cozinha)'),

/* Serviço 46: Eletricidade (218109315 - 25.00) */
(46, '2025-03-01 14:00:00', '2025-03-01 16:00:00', 25.00, 'Diagnóstico e reparação de curto-circuito no quadro elétrico'),

/* Serviço 47: Reparação Doméstica (298732856 - 35.00) */
(47, '2025-05-20 16:00:00', '2025-05-20 18:00:00', 35.00, 'Substituição de fechadura da porta de entrada e afinação'),

/* Serviço 48: Jardinagem (293022827 - 40.00) */
(48, '2025-07-05 08:00:00', '2025-07-05 13:00:00', 40.00, 'Aplicação de fertilizantes, tratamento fitossanitário e rega automática'),

/* Serviço 49: Carro – Manutenção (271345598 - 25.00) */
(49, '2025-09-10 15:00:00', '2025-09-10 16:30:00', 25.00, 'Diagnóstico e recarga do sistema de ar condicionado'),

/* Serviço 50: Desinfeção (276570417 - 40.00) */
(50, '2025-11-30 14:00:00', '2025-11-30 16:00:00', 40.00, 'Desinfeção de áreas comuns em condomínio e emissão de certificado');

-- Criaçao de serviços e tarefas com diferentes tempos dexecução para responder à Q.



-- 1. Tabela FATURA (Entidade Forte, Ligada 1:1 ao SERVICO)
-- O campo id_servico é UNIQUE para garantir que cada serviço só é faturado uma vez.
CREATE TABLE FATURA (
    id_fatura INT PRIMARY KEY AUTO_INCREMENT,
    id_servico INT NOT NULL UNIQUE, 
    data_emissao DATE NOT NULL,
    valor_total_bruto DECIMAL(10, 2) NOT NULL,
    nif_cliente_fatura VARCHAR(15) NULL, -- NIF do Cliente, OPCIONAL
    
    FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
);

-- ALTERAR A ESTRUTURA DA TABELA (Substitua a estrutura anterior por esta)
CREATE TABLE LINHA_FATURA (
   id_fatura INT NOT NULL,
   id_linha_fatura INT NOT NULL, -- Removido AUTO_INCREMENT
   id_tarefa INT NOT NULL UNIQUE, 
   
   valor_total_liquido DECIMAL(10, 2) NOT NULL,
   descricao_fatura VARCHAR(255),
   
   PRIMARY KEY (id_fatura, id_linha_fatura), 
   FOREIGN KEY (id_fatura) REFERENCES FATURA(id_fatura),
   FOREIGN KEY (id_tarefa) REFERENCES TAREFAS(id_tarefa)
);

-- Popular tabela FATURA

INSERT INTO FATURA (id_servico, data_emissao, nif_cliente_fatura) VALUES 
/* --- SERVIÇOS 1 a 10 (id_fatura será 1 a 10) --- */
(1, '2023-01-10', NULL),             
(2, '2023-03-25', '215251531'),      
(3, '2023-05-15', NULL),           
(4, '2023-07-20', '228089000'),      
(5, '2023-09-05', '234423247'),      
(6, '2023-11-20', NULL),           
(7, '2024-01-01', '236508812'),      
(8, '2024-03-12', '237395668'),      
(9, '2024-04-01', NULL),           
(10, '2024-06-16', '245205885'),    

/* --- SERVIÇOS 21 a 30 (id_fatura será 11 a 20) --- */
(21, '2023-03-05', '215251531'),  
(22, '2023-05-22', '224716247'),  
(23, '2023-07-14', '228089000'),  
(24, '2023-09-08', '234423247'),  
(25, '2023-11-03', '236355901'),  
(26, '2024-01-28', '245205885'),  
(27, '2024-03-19', '251597401'),  
(28, '2024-05-07', '263808498'),  
(29, '2023-06-10', '265053671'),  
(30, '2023-08-20', '274323329');

-- Popular tabela linha fatura

INSERT INTO LINHA_FATURA (id_fatura, id_linha_fatura, id_tarefa, valor_total_liquido, descricao_fatura) VALUES 
-- Fatura 1 (id_servico=1, Tarefas 1, 2)
(1, 1, 1, 60.00, 'Administração de medicação intravenosa'), 
(1, 2, 2, 20.00, 'Registo de sinais vitais'), 
-- Fatura 2 (id_servico=2, Tarefa 3)
(2, 1, 3, 45.00, 'Sessão de terapia ocupacional'), 
-- Fatura 3 (id_servico=3, Tarefa 4)
(3, 1, 4, 46.00, 'Ajuda na higiene pessoal e refeição'), 
-- Fatura 4 (id_servico=4, Tarefa 5)
(4, 1, 5, 10.00, 'Avaliação e administração de Primeiros Socorros'), 
-- Fatura 5 (id_servico=5, Tarefa 6)
(5, 1, 6, 45.00, 'Sessão de fisioterapia (Reabilitação)'), 
-- Fatura 6 (id_servico=6, Tarefa 7)
(6, 1, 7, 30.00, 'Troca e limpeza de penso complexo'), 
-- Fatura 7 (id_servico=7, Tarefas 8, 9)
(7, 1, 8, 108.00, 'Preparação e aplicação da primeira demão'),
(7, 2, 9, 108.00, 'Aplicação da segunda demão e limpeza final'),
-- Fatura 8 (id_servico=8, Tarefa 10)
(8, 1, 10, 45.00, 'Reparação de fuga em cano da cozinha'),
-- Fatura 9 (id_servico=9, Tarefa 11)
(9, 1, 11, 50.00, 'Instalação de novo ponto de luz e tomada'),
-- Fatura 10 (id_servico=10, Tarefa 12)
(10, 1, 12, 120.00, 'Montagem de roupeiro embutido'),

/* --- Faturas 11 a 20 (Serviços 21-30) --- */
-- Fatura 11 (id_servico=21, Tarefa 22)
(11, 1, 22, 27.75, 'Ajuste e lubrificação de porta de correr encravada'), 
-- Fatura 12 (id_servico=22, Tarefas 23, 24)
(12, 1, 23, 30.00, 'Diagnóstico de avaria em máquina de lavar roupa'),  
(12, 2, 24, 40.00, 'Substituição de resistência avariada e teste'),
-- Fatura 13 (id_servico=23, Tarefa 25)
(13, 1, 25, 72.00, 'Corte de relva, aparo de sebes e recolha de lixo vegetal'), 
-- Fatura 14 (id_servico=24, Tarefa 26)
(14, 1, 26, 35.00, 'Reparação e troca de motor de estore elétrico'), 
-- Fatura 15 (id_servico=25, Tarefa 27)
(15, 1, 27, 30.00, 'Substituição de bomba de drenagem da máquina de secar'), 
-- Fatura 16 (id_servico=26, Tarefa 28)
(16, 1, 28, 360.00, 'Poda de árvore de médio porte, limpeza e remoção de resíduos'), 
-- Fatura 17 (id_servico=27, Tarefa 29)
(17, 1, 29, 30.00, 'Fixação de prateleiras e reparação de calha de gaveta'), 
-- Fatura 18 (id_servico=28, Tarefa 30)
(18, 1, 30, 44.00, 'Diagnóstico de avaria em forno e troca de termóstato'), 
-- Fatura 19 (id_servico=29, Tarefa 31)
(19, 1, 31, 57.50, 'Mudança de óleo, filtro de óleo e filtro de ar'), 
-- Fatura 20 (id_servico=30, Tarefa 32)
(20, 1, 32, 75.00, 'Lavagem interior e exterior completa com aspiração e tratamento de estofos');


-- Popular os roles

INSERT INTO USER_ROLES (id, id_role)
SELECT ut.id, 3
FROM USER_TABLE ut
JOIN PRESTADOR p ON p.nif = ut.nif;


INSERT INTO USER_ROLES (id, id_role)
SELECT ut.id, 2
FROM USER_TABLE ut
JOIN CLIENTE c ON c.nif = ut.nif
WHERE ut.nif NOT IN (SELECT nif FROM PRESTADOR); -- COMO TEMOS PESSOAS QUE SAO TANTO PRESTADORES COMO CLIENTES ISTO GARANTE QUE SÓ OS QUE SAO PURAMENTE CLIENTE TÉM ROLE CLIENTE
e por fim o que fiz para adição de data de pagamento
UPDATE SERVICO
SET data_pagamento = DATE_ADD(data_aquisicao, INTERVAL FLOOR(RAND() * 60) DAY)
WHERE RAND() < 0.7;




