import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Scanner;

public class Auth {


    //  OBJETO DE RETORNO DO LOGIN (id_user + nif)

    public static class AuthResult {
        public int idUser;
        public String nif;

        public AuthResult(int idUser, String nif) {
            this.idUser = idUser;
            this.nif = nif;
        }
    }


    //  LOGIN (DEVOLVE id_user + nif)

    public static AuthResult authenticateUser(Connection conn) {
        if (conn == null) {
            System.out.println("ERRO: Não existe ligação à Base de Dados.");
            return null;
        }

        Scanner sc = new Scanner(System.in);

        System.out.println("\n===== LOGIN =====");
        System.out.print("Username: ");
        String username = sc.nextLine().trim();

        System.out.print("Password: ");
        String password = sc.nextLine().trim();

        String sql =
                "SELECT id, nif " +
                        "FROM USER_TABLE " +
                        "WHERE username = ? AND password = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int idUser = rs.getInt("id");
                String nif = rs.getString("nif"); // pode ser null (ADMIN)

                // ADMIN não tem NIF → mensagem especial
                if (nif == null) {
                    System.out.println("\nBem‑Vindo(a) Administrador!");
                } else {
                    String nome = getNomeCompleto(conn, nif);
                    if (nome != null) {
                        System.out.println("\nBem‑Vindo(a) " + nome + "!");
                    }
                }

                return new AuthResult(idUser, nif);
            } else {
                System.out.println("Credenciais inválidas.");
                return null;
            }

        } catch (SQLException e) {
            System.out.println("Erro ao autenticar utilizador: " + e.getMessage());
            return null;
        }
    }


    //  OBTER NOME COMPLETO (CLIENTES E PRESTADORES)

    private static String getNomeCompleto(Connection conn, String nif) {
        String sql =
                "SELECT CONCAT(primeiro_nome, ' ', ultimo_nome) AS nome " +
                        "FROM PESSOA " +
                        "WHERE nif = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nif);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getString("nome");
            }

        } catch (SQLException e) {
            System.out.println("Erro ao obter nome do utilizador: " + e.getMessage());
        }

        return null;
    }


    //  OBTER ROLE

    public static String getUserRole(Connection conn, int idUser, String nif) {
        if (conn == null) return null;

        String sql;

        // ADMIN → nif é null → procurar pelo id_user
        if (nif == null) {
            sql = "SELECT r.role " +
                    "FROM USER_ROLES ur " +
                    "INNER JOIN ROLES r ON r.id_role = ur.id_role " +
                    "WHERE ur.id = ?";
        } else {
            sql = "SELECT r.role " +
                    "FROM USER_TABLE ut " +
                    "INNER JOIN USER_ROLES ur ON ut.id = ur.id " +
                    "INNER JOIN ROLES r ON r.id_role = ur.id_role " +
                    "WHERE ut.nif = ?";
        }

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            if (nif == null) {
                ps.setInt(1, idUser);
            } else {
                ps.setString(1, nif);
            }

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getString("role"); // ADMIN, CLIENTE, PRESTADOR
            }

        } catch (SQLException e) {
            System.out.println("Erro ao obter role do utilizador: " + e.getMessage());
        }

        return null;
    }
}
