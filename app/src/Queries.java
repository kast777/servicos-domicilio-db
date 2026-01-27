import java.sql.*;
import java.util.Scanner;
import java.util.Collections;

public class Queries {

    //Menu de escolha do query a executar
    public static void runPredefinedQueries(Connection conn) {

        String[] queriesMenu = {
                "1  - Q1: Prestadores CANALIZADOR por freguesia",
                "2  - Q2: Prestador com mais serviços por ano",
                "3  - Q3: Faturas não pagas",
                "4  - Q4: Prestadores de PINTURA numa freguesia",
                "5  - Q5: Prestador que demorou mais/menos numa tarefa",
                "6  - Q6: Apólices clientes Silva",
                "7  - Q7: Faturação total FISIOTERAPIA",
                "8  - Q8: Clientes com faturas por pagar há mais de um ano",
                "9  - Q9: Serviços isentos de IVA",
                "10 - Q10: Tempo médio serviços automóvel (IN)",
                "11 - Q11: Enfermagem com restrições (WHERE + HAVING)",
                "12 - Q12: Clientes cujo seguro cobre o serviço",
                "13 - Q13: Prestadores que trabalharam fora do concelho",
                "X  - Voltar ao menu principal"
        };

        String opMenu;


        while (!(opMenu = getMenuOption(queriesMenu)).equals("X")) {

            switch (opMenu) {
                case "1":  queryQ1(conn); break;
                case "2":  queryQ2(conn); break;
                case "3":  queryQ3(conn); break;
                case "4":  queryQ4(conn); break;
                case "5":  queryQ5(conn); break;
                case "6":  queryQ6(conn); break;
                case "7":  queryQ7(conn); break;
                case "8":  queryQ8(conn); break;
                case "9":  queryQ9(conn); break;
                case "10": queryQ10(conn); break;
                case "11": queryQ11(conn); break;
                case "12": queryQ12(conn); break;
                case "13": queryQ13(conn); break;

                default:
                    System.out.println("Opção inválida");
            }
        }
    }


    private static String getMenuOption(String[] menu) {
        for (String item : menu)
            System.out.println("\t" + item);

        System.out.print("\n\tOpção: ");
        Scanner sc = new Scanner(System.in);
        String option = sc.next();
        return option.toUpperCase();
    }


    private static void showQueryResults(Connection conn, String query) {
        try (
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(query)
        ) {
            ResultSetMetaData meta = rs.getMetaData();
            int nCols = meta.getColumnCount();

            // Cabeçalho
            System.out.println(String.join("", Collections.nCopies(nCols, "+----------------------")) + "+");
            for (int i = 1; i <= nCols; i++) {
                System.out.printf("| %-20s ", meta.getColumnName(i));
            }
            System.out.println("|");
            System.out.println(String.join("", Collections.nCopies(nCols, "+----------------------")) + "+");

            while (rs.next()) {
                for (int i = 1; i <= nCols; i++) {
                    System.out.printf("| %-20s ", rs.getString(i));
                }
                System.out.println("|");
                System.out.println(String.join("", Collections.nCopies(nCols, "+----------------------")) + "+");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


        private static void queryQ1 (Connection conn){
            Scanner sc = new Scanner(System.in);
            System.out.print("Introduza o ID do Concelho: ");
            int idConc = sc.nextInt();

            String sql =
                    "SELECT f.nome_freg AS 'Nome da Freguesia', " +
                            "COUNT(CASE WHEN p.titulo = 'Canalizador' THEN 1 END) AS 'Canalizadores' " +
                            "FROM FREGUESIA f " +
                            "LEFT JOIN PESSOA pe ON pe.id_freg = f.id_freg " +
                            "LEFT JOIN PRESTADOR p ON p.nif = pe.nif " +
                            "WHERE f.id_conc = " + idConc + " " +
                            "GROUP BY f.nome_freg " +
                            "ORDER BY f.nome_freg";

            showQueryResults(conn, sql);
        }

        private static void queryQ2 (Connection conn){
            String sql =
                    "SELECT T_Prestador.ano, CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador, " +
                            "T_Prestador.total_servicos " +
                            "FROM ( " +
                            "   SELECT YEAR(data_aquisicao) AS ano, nif_prestador, COUNT(*) AS total_servicos " +
                            "   FROM SERVICO GROUP BY ano, nif_prestador " +
                            ") AS T_Prestador " +
                            "INNER JOIN PESSOA pe ON pe.nif = T_Prestador.nif_prestador " +
                            "INNER JOIN ( " +
                            "   SELECT ano, MAX(total_servicos) AS MaxServicos FROM ( " +
                            "       SELECT YEAR(data_aquisicao) AS ano, nif_prestador, COUNT(*) AS total_servicos " +
                            "       FROM SERVICO GROUP BY ano, nif_prestador " +
                            "   ) AS T2 GROUP BY ano " +
                            ") AS T_MaxPorAno " +
                            "ON T_Prestador.ano = T_MaxPorAno.ano AND T_Prestador.total_servicos = T_MaxPorAno.MaxServicos " +
                            "ORDER BY T_Prestador.ano DESC";

            showQueryResults(conn, sql);
        }

        private static void queryQ3 (Connection conn){
            String sql =
                    "SELECT s.id_servico, s.data_aquisicao, s.nif_cliente, " +
                            "CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente, " +
                            "'Não Emitida' AS estado_fatura " +
                            "FROM SERVICO s " +
                            "INNER JOIN PESSOA pe ON s.nif_cliente = pe.nif " +
                            "LEFT JOIN FATURA f ON s.id_servico = f.id_servico " +
                            "WHERE f.id_fatura IS NULL " +
                            "ORDER BY s.nif_cliente";

            showQueryResults(conn, sql);
        }

        private static void queryQ4 (Connection conn){
            Scanner sc = new Scanner(System.in);
            System.out.print("Introduza o ID da Freguesia: ");
            int idFreg = sc.nextInt();

            String sql =
                    "SELECT DISTINCT CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador, " +
                            "pe.n_telefone, pe.email " +
                            "FROM FREGUESIA f " +
                            "INNER JOIN PESSOA pe ON pe.id_freg = f.id_freg " +
                            "INNER JOIN PRESTADOR p ON p.nif = pe.nif " +
                            "WHERE f.id_freg = " + idFreg + " AND p.titulo = 'Pintor' " +
                            "ORDER BY nome_prestador";

            showQueryResults(conn, sql);
        }


    private static void queryQ5(Connection conn) {
        Scanner sc = new Scanner(System.in);

        try {
            // 1. LISTAR TAREFAS DISPONÍVEIS
            String sqlLista =
                    "SELECT DISTINCT designacao " +
                            "FROM TAREFAS " +
                            "ORDER BY designacao";

            System.out.println("\n===== LISTA DE TAREFAS DISPONÍVEIS =====");

            try (Statement st = conn.createStatement();
                 ResultSet rs = st.executeQuery(sqlLista)) {

                while (rs.next()) {
                    System.out.println("- " + rs.getString("designacao"));
                }
            }

            // 2. PEDIR DESIGNACAO AO UTILIZADOR
            System.out.print("\nIntroduza a designação da tarefa: ");
            String designacao = sc.nextLine().trim();

            // 3. QUERY PRINCIPAL (SEM PREPAREDSTATEMENT)
            String sql =
                    "SELECT CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS nome_completo, " +
                            "       FORMAT(res.duracao_horas, 2) AS duracao_horas, " +
                            "       res.classificacao " +
                            "FROM ( " +
                            "   (SELECT 'Mais Tempo de Execução' AS classificacao, " +
                            "           TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600 AS duracao_horas, " +
                            "           s.nif_prestador " +
                            "    FROM TAREFAS t " +
                            "    INNER JOIN SERVICO s ON s.id_servico = t.id_servico " +
                            "    WHERE t.designacao = '" + designacao + "' " +
                            "    ORDER BY TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600 DESC " +
                            "    LIMIT 1) " +
                            "   UNION ALL " +
                            "   (SELECT 'Menos Tempo de Execução', " +
                            "           TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600, " +
                            "           s.nif_prestador " +
                            "    FROM TAREFAS t " +
                            "    INNER JOIN SERVICO s ON s.id_servico = t.id_servico " +
                            "    WHERE t.designacao = '" + designacao + "' " +
                            "    ORDER BY TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio)) / 3600 ASC " +
                            "    LIMIT 1) " +
                            ") AS res " +
                            "INNER JOIN PESSOA p ON p.nif = res.nif_prestador " +
                            "ORDER BY res.duracao_horas DESC";


            // 4. EXECUTAR USANDO O TEU MÉTODO ORIGINAL
            showQueryResults(conn, sql);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }




    private static void queryQ6 (Connection conn){
            String sql =
                    "SELECT CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente, pe.email, " +
                            "s.numero_apolice, s.data_validade " +
                            "FROM PESSOA pe " +
                            "INNER JOIN CLIENTE cl ON pe.nif = cl.nif " +
                            "LEFT JOIN SEGURO s ON cl.nif = s.nif " +
                            "WHERE pe.ultimo_nome = 'Silva' " +
                            "ORDER BY pe.primeiro_nome, s.numero_apolice";

            showQueryResults(conn, sql);
        }


        private static void queryQ7 (Connection conn){
            String sql =
                    "SELECT CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS NomePrestador, " +
                            "s.nif_prestador, ts.designacao, " +
                            "SUM((TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio))/3600) * t.preco_hora_aplicado * (1 + s.IVA/100)) AS ValorTotal, " +
                            "s.IVA " +
                            "FROM PESSOA p " +
                            "INNER JOIN SERVICO s ON p.nif = s.nif_prestador " +
                            "INNER JOIN TIPO_SERVICO ts ON s.id_tipo_servico = ts.id_tipo_servico " +
                            "INNER JOIN TAREFAS t ON s.id_servico = t.id_servico " +
                            "INNER JOIN LINHA_FATURA lf ON lf.id_tarefa = t.id_tarefa " +
                            "WHERE ts.designacao = 'Fisioterapia' " +
                            "GROUP BY s.nif_prestador, p.primeiro_nome, p.ultimo_nome " +
                            "ORDER BY ValorTotal DESC";

            showQueryResults(conn, sql);
        }

    private static void queryQ8(Connection conn) {
        String sql =
                "SELECT DISTINCT " +
                        "    CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS nome_cliente, " +
                        "    CONCAT(p.nome_rua, ', Nº ', p.n_residencia, ' ', p.andar, ', ', " +
                        "           p.cod_3_digitos, '-', p.cod_4_digitos) AS morada " +
                        "FROM PESSOA p " +
                        "INNER JOIN CLIENTE c ON p.nif = c.nif " +
                        "INNER JOIN SERVICO s ON s.nif_cliente = c.nif " +
                        "WHERE s.data_pagamento IS NULL " +
                        "  AND s.data_aquisicao < DATE_SUB(CURDATE(), INTERVAL 1 YEAR) " +
                        "ORDER BY nome_cliente";

        showQueryResults(conn, sql);
    }



    private static void queryQ9 (Connection conn){
            String sql =
                    "SELECT s.id_servico, s.data_aquisicao, pr.nif, " +
                            "CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome, f.id_fatura, " +
                            "IF(f.id_fatura IS NOT NULL, 'Paga', 'Não Faturado') AS estado " +
                            "FROM SERVICO s " +
                            "LEFT JOIN FATURA f ON f.id_servico = s.id_servico " +
                            "INNER JOIN PRESTADOR pr ON pr.nif = s.nif_prestador " +
                            "INNER JOIN PESSOA pe ON pe.nif = s.nif_prestador " +
                            "WHERE s.IVA = 0 " +
                            "ORDER BY s.id_servico";

            showQueryResults(conn, sql);
        }


        private static void queryQ10 (Connection conn){
            String sql =
                    "SELECT CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador, " +
                            "s.nif_prestador, " +
                            "ROUND(AVG(TIME_TO_SEC(TIMEDIFF(t.data_fim, t.data_inicio))/3600),1) AS tempo_medio, " +
                            "COUNT(s.id_servico) AS total_servicos " +
                            "FROM SERVICO s " +
                            "INNER JOIN TAREFAS t ON s.id_servico = t.id_servico " +
                            "INNER JOIN PESSOA pe ON s.nif_prestador = pe.nif " +
                            "WHERE s.id_tipo_servico IN (SELECT id_tipo_servico FROM TIPO_SERVICO WHERE designacao LIKE 'Carro%') " +
                            "GROUP BY s.nif_prestador, nome_prestador " +
                            "ORDER BY tempo_medio ASC";

            showQueryResults(conn, sql);
        }


        private static void queryQ11 (Connection conn){
            String sql =
                    "SELECT CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_prestador, " +
                            "s.nif_prestador, COUNT(s.id_servico) AS total, YEAR(s.data_aquisicao) AS ano " +
                            "FROM SERVICO s " +
                            "INNER JOIN PESSOA pe ON s.nif_prestador = pe.nif " +
                            "WHERE s.id_tipo_servico = 2 AND YEAR(s.data_aquisicao) = 2024 " +
                            "GROUP BY s.nif_prestador, nome_prestador, ano " +
                            "HAVING COUNT(s.id_servico) > 1 " +
                            "ORDER BY total DESC";

            showQueryResults(conn, sql);
        }

        // ===========================
// Q12 — Clientes cujo seguro pode cobrir o serviço adquirido
// ===========================
        private static void queryQ12 (Connection conn){
            String sql =
                    "SELECT CONCAT(pe.primeiro_nome, ' ', pe.ultimo_nome) AS nome_cliente, " +
                            "sg.tipo_seguro AS designacao_seguro, ts.designacao AS tipo_servico_adquirido, " +
                            "s.data_aquisicao, " +
                            "IF( " +
                            "   ((sg.tipo_seguro LIKE '%Automóvel%' OR sg.tipo_seguro LIKE '%Motociclo%') AND ts.designacao LIKE 'Carro%'), " +
                            "   'SIM - PROVÁVEL COBERTURA AUTO', " +
                            "   IF( " +
                            "       ((sg.tipo_seguro LIKE '%Habitação%' OR sg.tipo_seguro LIKE '%Multiriscos%') AND " +
                            "       (ts.designacao IN ('Canalização','Reparação Doméstica','Eletricidade') OR ts.designacao LIKE '%domésticos%')), " +
                            "       'SIM - PROVÁVEL COBERTURA CASA', " +
                            "       IF( " +
                            "           (sg.tipo_seguro LIKE '%Saúde%' AND ts.designacao IN ('Fisioterapia','Enfermagem','Massagens','Saúde')), " +
                            "           'SIM - PROVÁVEL COBERTURA SAÚDE', " +
                            "           'NÃO / SEM RELAÇÃO COM APÓLICE' " +
                            "       ) " +
                            "   ) " +
                            ") AS analise_similaridade " +
                            "FROM SEGURO sg " +
                            "INNER JOIN PESSOA pe ON sg.nif = pe.nif " +
                            "LEFT JOIN SERVICO s ON s.nif_cliente = sg.nif " +
                            "LEFT JOIN TIPO_SERVICO ts ON s.id_tipo_servico = ts.id_tipo_servico " +
                            "WHERE ( " +
                            "   ((sg.tipo_seguro LIKE '%Automóvel%' OR sg.tipo_seguro LIKE '%Motociclo%') AND ts.designacao LIKE 'Carro%') " +
                            "   OR " +
                            "   ((sg.tipo_seguro LIKE '%Habitação%' OR sg.tipo_seguro LIKE '%Multiriscos%') AND " +
                            "   (ts.designacao IN ('Canalização','Reparação Doméstica','Eletricidade') OR ts.designacao LIKE '%domésticos%')) " +
                            "   OR " +
                            "   (sg.tipo_seguro LIKE '%Saúde%' AND ts.designacao IN ('Fisioterapia','Enfermagem','Massagens','Saúde')) " +
                            ") " +
                            "ORDER BY nome_cliente, sg.tipo_seguro, s.data_aquisicao";

            showQueryResults(conn, sql);
        }

        private static void queryQ13 (Connection conn){
            String sql =
                    "SELECT CONCAT(pp.primeiro_nome, ' ', pp.ultimo_nome) AS nome_prestador, " +
                            "cp.nome_conc AS concelho_prestador, " +
                            "CONCAT(pc.primeiro_nome, ' ', pc.ultimo_nome) AS nome_cliente, " +
                            "cc.nome_conc AS concelho_cliente, " +
                            "s.data_aquisicao, ts.designacao AS tipo_servico " +
                            "FROM SERVICO s " +
                            "INNER JOIN PESSOA pp ON s.nif_prestador = pp.nif " +
                            "INNER JOIN CONCELHO cp ON pp.id_conc = cp.id_conc " +
                            "INNER JOIN PESSOA pc ON s.nif_cliente = pc.nif " +
                            "INNER JOIN CONCELHO cc ON pc.id_conc = cc.id_conc " +
                            "INNER JOIN TIPO_SERVICO ts ON s.id_tipo_servico = ts.id_tipo_servico " +
                            "WHERE cp.id_conc <> cc.id_conc " +
                            "ORDER BY nome_prestador, nome_cliente, s.data_aquisicao";

            showQueryResults(conn, sql);
        }



        /*
        Funções adicionais para além das basic queries
         */


    public static void querySearchServices(Connection conn) {
        Scanner sc = new Scanner(System.in);

        try {
            // 1. LISTAR TIPOS DE SERVIÇO
            String sqlTipos =
                    "SELECT id_tipo_servico, designacao " +
                            "FROM TIPO_SERVICO " +
                            "ORDER BY id_tipo_servico";

            System.out.println("\n===== LISTA DE TIPOS DE SERVIÇO =====");

            try (Statement st = conn.createStatement();
                 ResultSet rs = st.executeQuery(sqlTipos)) {

                while (rs.next()) {
                    System.out.printf("%d - %s\n",
                            rs.getInt("id_tipo_servico"),
                            rs.getString("designacao"));
                }
            }

            System.out.println("\nInsira 'q' para sair.");
            System.out.print("Escolha o ID do serviço: ");
            String input = sc.nextLine().trim();

            if (input.equalsIgnoreCase("q")) {
                System.out.println("A sair...");
                return;
            }

            int idEscolhido;
            try {
                idEscolhido = Integer.parseInt(input);
            } catch (NumberFormatException e) {
                System.out.println("Entrada inválida.");
                return;
            }

            // 2. LISTAR PRESTADORES QUE JÁ EXECUTARAM ESSE TIPO DE SERVIÇO
            String sqlPrestadores =
                    "SELECT DISTINCT CONCAT(p.primeiro_nome, ' ', p.ultimo_nome) AS nome, " +
                            "       p.email, c.nome_conc, f.nome_freg " +
                            "FROM SERVICO s " +
                            "INNER JOIN PRESTADOR pr ON pr.nif = s.nif_prestador " +
                            "INNER JOIN PESSOA p ON p.nif = pr.nif " +
                            "INNER JOIN CONCELHO c ON c.id_conc = p.id_conc " +
                            "INNER JOIN FREGUESIA f ON f.id_conc = p.id_conc AND f.id_freg = p.id_freg " +
                            "WHERE s.id_tipo_servico = ? " +
                            "ORDER BY nome";

            System.out.println("\n===== PRESTADORES DE SERVIÇO =====");

            try (PreparedStatement ps = conn.prepareStatement(sqlPrestadores)) {
                ps.setInt(1, idEscolhido);
                ResultSet rs = ps.executeQuery();

                boolean found = false;

                while (rs.next()) {
                    found = true;
                    System.out.printf(
                            "Nome: %s\nEmail: %s\nConcelho: %s\nFreguesia: %s\n\n",
                            rs.getString("nome"),
                            rs.getString("email"),
                            rs.getString("nome_conc"),
                            rs.getString("nome_freg")
                    );
                }

                if (!found) {
                    System.out.println("Nenhum prestador encontrado para este serviço.");
                }
            }

            System.out.println("Insira 'q' para sair.");
            System.out.print("Opção: ");
            String exitInput = sc.nextLine().trim();

            if (exitInput.equalsIgnoreCase("q")) {
                System.out.println("A sair...");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


    public static void verFaturas(Connection conn, String nif, boolean pagas) {

        String sql =
                "SELECT s.id_servico, ts.designacao AS descricao, " +
                        "       s.data_aquisicao, s.data_pagamento, " +
                        "       ROUND(SUM((TIMESTAMPDIFF(MINUTE, t.data_inicio, t.data_fim) / 60) * t.preco_hora_aplicado) * (1 + s.IVA / 100), 2) AS preco_final, " +
                        "       p.primeiro_nome, p.ultimo_nome " +
                        "FROM SERVICO s " +
                        "INNER JOIN TIPO_SERVICO ts ON ts.id_tipo_servico = s.id_tipo_servico " +
                        "INNER JOIN PESSOA p ON p.nif = s.nif_prestador " +
                        "INNER JOIN TAREFAS t ON t.id_servico = s.id_servico " +
                        "WHERE s.nif_cliente = ? " +
                        (pagas ? "AND s.data_pagamento IS NOT NULL " : "AND s.data_pagamento IS NULL ") +
                        "GROUP BY s.id_servico";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nif);
            ResultSet rs = ps.executeQuery();

            System.out.println("\n===== " + (pagas ? "FATURAS PAGAS" : "FATURAS NÃO PAGAS") + " =====");

            while (rs.next()) {
                System.out.println("Serviço: " + rs.getInt("id_servico"));
                System.out.println("Descrição: " + rs.getString("descricao"));
                System.out.println("Data Serviço: " + rs.getString("data_aquisicao"));
                System.out.println("Data Pagamento: " + rs.getString("data_pagamento"));
                System.out.println("Preço Final: " + rs.getDouble("preco_final"));
                System.out.println("Prestador: " + rs.getString("primeiro_nome") + " " + rs.getString("ultimo_nome"));
                System.out.println("--------------------------------------");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }



    public static void verServicosPrestados(Connection conn, String nif) {

        String sql =
                "SELECT s.id_servico, ts.designacao AS descricao, " +
                        "       s.data_aquisicao, s.data_pagamento, " +
                        "       ROUND(SUM((TIMESTAMPDIFF(MINUTE, t.data_inicio, t.data_fim) / 60) * t.preco_hora_aplicado) * (1 + s.IVA / 100), 2) AS preco_final, " +
                        "       c.primeiro_nome, c.ultimo_nome " +
                        "FROM SERVICO s " +
                        "INNER JOIN TIPO_SERVICO ts ON ts.id_tipo_servico = s.id_tipo_servico " +
                        "INNER JOIN TAREFAS t ON t.id_servico = s.id_servico " +
                        "INNER JOIN PESSOA c ON c.nif = s.nif_cliente " +
                        "WHERE s.nif_prestador = ? " +
                        "GROUP BY s.id_servico";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nif);
            ResultSet rs = ps.executeQuery();

            System.out.println("\n===== SERVIÇOS PRESTADOS =====");

            while (rs.next()) {
                System.out.println("Serviço: " + rs.getInt("id_servico"));
                System.out.println("Descrição: " + rs.getString("descricao"));
                System.out.println("Data Serviço: " + rs.getString("data_aquisicao"));
                System.out.println("Data Pagamento: " + rs.getString("data_pagamento"));
                System.out.println("Preço Final: " + rs.getDouble("preco_final"));
                System.out.println("Cliente: " + rs.getString("primeiro_nome") + " " + rs.getString("ultimo_nome"));
                System.out.println("--------------------------------------");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


    public static void verDadosUtilizador(Connection conn, String nif) {

        String sql =
                "SELECT p.nif, p.primeiro_nome, p.ultimo_nome, p.email, p.n_telefone, " +
                        "       p.nome_rua, p.n_residencia, p.andar, p.cod_3_digitos, p.cod_4_digitos, " +
                        "       c.nome_conc, f.nome_freg, r.role " +
                        "FROM PESSOA p " +
                        "INNER JOIN CONCELHO c ON c.id_conc = p.id_conc " +
                        "INNER JOIN FREGUESIA f ON f.id_freg = p.id_freg AND f.id_conc = p.id_conc " +
                        "INNER JOIN USER_TABLE ut ON ut.nif = p.nif " +
                        "INNER JOIN USER_ROLES ur ON ur.id = ut.id " +
                        "INNER JOIN ROLES r ON r.id_role = ur.id_role " +
                        "WHERE p.nif = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nif);
            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                System.out.println("Nenhum utilizador encontrado com esse NIF.");
                return;
            }

            System.out.println("\n===== DADOS DO UTILIZADOR =====\n");

            System.out.println("NIF: " + rs.getString("nif"));
            System.out.println("Nome: " + rs.getString("primeiro_nome") + " " + rs.getString("ultimo_nome"));
            System.out.println("Email: " + rs.getString("email"));
            System.out.println("Telefone: " + rs.getString("n_telefone"));
            System.out.println("Role: " + rs.getString("role"));

            System.out.println("\n--- Morada ---");
            System.out.println("Rua: " + rs.getString("nome_rua"));
            System.out.println("Nº Residência: " + rs.getString("n_residencia"));
            System.out.println("Andar: " + rs.getString("andar"));
            System.out.println("Código Postal: " +
                    rs.getString("cod_3_digitos") + "-" + rs.getString("cod_4_digitos"));
            System.out.println("Concelho: " + rs.getString("nome_conc"));
            System.out.println("Freguesia: " + rs.getString("nome_freg"));

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }







}



