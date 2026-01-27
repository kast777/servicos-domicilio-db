import java.sql.*;
import java.util.Scanner;

public class DataManipulation {

    // FUNÇÃO AUXILIAR CRIADA PARA SIMPLIFICAR CODIGO EM INSERT PESSOA. GARANTE QUE SE O USER SÓ DER ENTER QUANDO ALGO E PEDIDO QUE ASSUME ISSO COMO NULL E NAO ESPAÇO
    public static String readOptionalString(Scanner sc) {
        String input = sc.nextLine().trim();
        return input.isEmpty() ? null : input;
    }




    public static void insertConcelho(Connection conn) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Nome do Concelho: ");
        String nome = sc.nextLine();

        String sql = "INSERT INTO CONCELHO(nome_conc) VALUES(?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nome);
            ps.executeUpdate();
            System.out.println("Concelho inserido com sucesso!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static void insertFreguesia(Connection conn) {
        Scanner sc = new Scanner(System.in);

        System.out.print("ID do Concelho: ");
        int idConc = sc.nextInt();
        sc.nextLine(); // limpar buffer

        System.out.print("ID da Freguesia: ");
        int idFreg = sc.nextInt();
        sc.nextLine();

        System.out.print("Nome da Freguesia: ");
        String nome = sc.nextLine();

        String sql = "INSERT INTO FREGUESIA(id_conc, id_freg, nome_freg) VALUES(?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idConc);
            ps.setInt(2, idFreg);
            ps.setString(3, nome);
            ps.executeUpdate();
            System.out.println("Freguesia inserida com sucesso!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static void insertPessoa(Connection conn) {
        Scanner sc = new Scanner(System.in);

        System.out.print("NIF: ");
        String nif = sc.nextLine();

        if (nifExists(conn, nif)) {
            System.out.println("ERRO: Já existe uma pessoa com esse NIF.");
            return;
        }

        System.out.print("Número Cartão de Cidadão (opcional): ");
        String ncc = readOptionalString(sc);

        System.out.print("Número Segurança Social (opcional): ");
        String nss = readOptionalString(sc);

        System.out.print("Número SNS (opcional): ");
        String sns = readOptionalString(sc);

        System.out.print("Primeiro nome: ");
        String primeiro = sc.nextLine();

        System.out.print("Último nome: ");
        String ultimo = sc.nextLine();

        System.out.print("Email (opcional): ");
        String email = readOptionalString(sc);

        System.out.print("Número de telefone (opcional): ");
        String telefone = readOptionalString(sc);

        System.out.print("Nome da rua (opcional): ");
        String nomeRua = readOptionalString(sc);

        System.out.print("Número da residência (opcional): ");
        String nResid = readOptionalString(sc);

        System.out.print("Andar (opcional): ");
        String andar = readOptionalString(sc);

        System.out.print("Código postal 3 dígitos: ");
        String cp3 = sc.nextLine();

        System.out.print("Código postal 4 dígitos: ");
        String cp4 = sc.nextLine();

        System.out.print("ID Concelho: ");
        int idConc = sc.nextInt();

        System.out.print("ID Freguesia: ");
        int idFreg = sc.nextInt();
        sc.nextLine(); // limpar buffer

        System.out.print("Crie um username para este utilizador: ");
        String username = sc.nextLine();

        System.out.print("Crie uma password: ");
        String password = sc.nextLine();

        System.out.println("Escolha o role para este utilizador:");
        System.out.println("1 - ADMIN");
        System.out.println("2 - CLIENTE");
        System.out.println("3 - PRESTADOR");
        System.out.print("Opção: ");
        int role = sc.nextInt();

        if (!roleExists(conn, role)) {
            System.out.println("ERRO: Role inválido.");
            return;
        }


        //  TRANSACÇÃO

        boolean originalAutoCommit;
        try {
            originalAutoCommit = conn.getAutoCommit();
        } catch (SQLException e) {
            e.printStackTrace();
            return;
        }

        try {
            conn.setAutoCommit(false);

            // 1) Inserir PESSOA
            String sqlPessoa =
                    "INSERT INTO PESSOA(" +
                            "nif, n_cc, n_ss, n_sns, primeiro_nome, ultimo_nome, email, " +
                            "n_telefone, nome_rua, n_residencia, andar, cod_3_digitos, " +
                            "cod_4_digitos, id_conc, id_freg) " +
                            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            try (PreparedStatement ps = conn.prepareStatement(sqlPessoa)) {
                ps.setString(1, nif);
                ps.setString(2, ncc);
                ps.setString(3, nss);
                ps.setString(4, sns);
                ps.setString(5, primeiro);
                ps.setString(6, ultimo);
                ps.setString(7, email);
                ps.setString(8, telefone);
                ps.setString(9, nomeRua);
                ps.setString(10, nResid);
                ps.setString(11, andar);
                ps.setString(12, cp3);
                ps.setString(13, cp4);
                ps.setInt(14, idConc);
                ps.setInt(15, idFreg);
                ps.executeUpdate();
            }

            // 2) Inserir USER_TABLE
            int idUser = -1;
            String sqlUser = "INSERT INTO USER_TABLE(username, password, nif) VALUES (?, ?, ?)";

            try (PreparedStatement ps = conn.prepareStatement(sqlUser, Statement.RETURN_GENERATED_KEYS)) {
                ps.setString(1, username);
                ps.setString(2, password);
                ps.setString(3, nif);
                ps.executeUpdate();

                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) idUser = rs.getInt(1);
                }
            }

            if (idUser == -1)
                throw new SQLException("Falha ao obter id do utilizador.");

            // 3) Inserir USER_ROLES (coluna correta é `id`)
            String sqlRole = "INSERT INTO USER_ROLES(id, id_role) VALUES (?, ?)";

            try (PreparedStatement ps = conn.prepareStatement(sqlRole)) {
                ps.setInt(1, idUser);
                ps.setInt(2, role);
                ps.executeUpdate();
            }

            conn.commit();
            System.out.println("Pessoa, utilizador e role inseridos com sucesso!");

        } catch (SQLException e) {
            try {
                conn.rollback();
                System.out.println("Erro: transação revertida.");
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
        } finally {
            try {
                conn.setAutoCommit(originalAutoCommit);
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }






    public static void updatePessoaEmail(Connection conn) {
        Scanner sc = new Scanner(System.in);

        System.out.print("NIF da pessoa: ");
        String nif = sc.nextLine();

        System.out.print("Novo email: ");
        String email = sc.nextLine();

        String sql = "UPDATE PESSOA SET email = ? WHERE nif = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, nif);
            ps.executeUpdate();
            System.out.println("Email atualizado com sucesso!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static void updatePessoaRole(Connection conn) {
        Scanner sc = new Scanner(System.in);

        System.out.print("NIF da pessoa: ");
        String nif = sc.nextLine();

        if (!nifExists(conn, nif)) {
            System.out.println("ERRO: NIF não encontrado.");
            return;
        }

        int idUser = getUserIdByNif(conn, nif);
        if (idUser == -1) {
            System.out.println("ERRO: Utilizador não encontrado.");
            return;
        }

        System.out.println("Escolha o novo role:");
        System.out.println("1 - ADMIN");
        System.out.println("2 - CLIENTE");
        System.out.println("3 - PRESTADOR");
        System.out.print("Opção: ");
        int role = sc.nextInt();

        if (!roleExists(conn, role)) {
            System.out.println("ERRO: Role inválido.");
            return;
        }

        String sql = "UPDATE USER_ROLES SET id_role = ? WHERE id_user = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, role);
            ps.setInt(2, idUser);
            ps.executeUpdate();
            System.out.println("Role atualizado com sucesso!");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }




    public static void deletePessoa(Connection conn) {
        Scanner sc = new Scanner(System.in);

        System.out.print("NIF da pessoa a remover: ");
        String nif = sc.nextLine();

        // Verificar se a pessoa existe
        if (!nifExists(conn, nif)) {
            System.out.println("ERRO: NIF não encontrado.");
            return;
        }

        // Obter o id do utilizador associado
        int idUser = getUserIdByNif(conn, nif);

        boolean originalAutoCommit;
        try {
            originalAutoCommit = conn.getAutoCommit();
        } catch (SQLException e) {
            e.printStackTrace();
            return;
        }

        try {
            conn.setAutoCommit(false);

            // Remover roles (se existir utilizador)
            if (idUser != -1) {
                String sqlRoles = "DELETE FROM USER_ROLES WHERE id = ?";
                try (PreparedStatement ps = conn.prepareStatement(sqlRoles)) {
                    ps.setInt(1, idUser);
                    ps.executeUpdate();
                }
            }

            // Remover utilizador (se existir)
            if (idUser != -1) {
                String sqlUser = "DELETE FROM USER_TABLE WHERE id = ?";
                try (PreparedStatement ps = conn.prepareStatement(sqlUser)) {
                    ps.setInt(1, idUser);
                    ps.executeUpdate();
                }
            }

            //  Remover pessoa
            String sqlPessoa = "DELETE FROM PESSOA WHERE nif = ?";
            try (PreparedStatement ps = conn.prepareStatement(sqlPessoa)) {
                ps.setString(1, nif);
                ps.executeUpdate();
            }

            conn.commit();
            System.out.println("Pessoa removida com sucesso!");

        } catch (SQLException e) {
            try {
                conn.rollback();
                System.out.println("Erro: transação revertida.");
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
        } finally {
            try {
                conn.setAutoCommit(originalAutoCommit);
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }



    /*
            Funções auxiliares
    */
    private static boolean nifExists(Connection conn, String nif) {
        String sql = "SELECT 1 FROM PESSOA WHERE nif = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nif);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            return false;
        }
    }

    private static boolean roleExists(Connection conn, int idRole) {
        String sql = "SELECT 1 FROM ROLES WHERE id_role = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idRole);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            return false;
        }
    }

    private static int getUserIdByNif(Connection conn, String nif) {
        String sql = "SELECT id FROM USER_TABLE WHERE nif = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nif);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt("id");
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

}






