import java.sql.*;
import java.util.Scanner;

public class Menus {

    // como podemos observar idUser nunca é usado. Isto não é um lapso, ficou aqui de modo a que caso seja necessário no futuro que possa ser utilizado(por exemplo coisas relacionadas com o ADMIN ja que este não tem NIF)
    public static void runUserMenu(Connection conn, int idUser, String nif, String role) {

        switch (role) {
            case "ADMIN":
                adminMenu(conn);
                break;

            case "CLIENTE":
                clienteMenu(conn, nif);
                break;

            case "PRESTADOR":
                prestadorMenu(conn, nif);
                break;

            default:
                System.out.println("ERRO: Role desconhecido.");
        }
    }

    private static void clienteMenu(Connection conn, String nif) {
        Scanner sc = new Scanner(System.in);
        char op;

        do {
            System.out.println("\n===== MENU CLIENTE =====");
            System.out.println("1 - Pesquisar Serviços");
            System.out.println("2 - Ver Faturas Pagas");
            System.out.println("3 - Ver Faturas Não Pagas");
            System.out.println("Q - Logout");
            System.out.print("Opção: ");

            op = sc.next().toUpperCase().charAt(0);

            switch (op) {
                case '1': Queries.querySearchServices(conn);
                    break;

                case '2':
                    Queries.verFaturas(conn, nif, true); // faturas pagas
                    break;

                case '3':
                    Queries.verFaturas(conn, nif, false); // não faturas não pagas
                    break;

                case 'Q': break;
                default: System.out.println("Opção inválida.");
            }

        } while (op != 'Q');
    }

    private static void prestadorMenu(Connection conn, String nif) {
        Scanner sc = new Scanner(System.in);
        char op;

        do {
            System.out.println("\n===== MENU PRESTADOR =====");
            System.out.println("1 - Pesquisar Serviços");
            System.out.println("2 - Ver Faturas Pagas");
            System.out.println("3 - Ver Faturas Não Pagas ");
            System.out.println("4 - Ver Serviços Prestados");
            System.out.println("Q - Logout");
            System.out.print("Opção: ");

            op = sc.next().toUpperCase().charAt(0);

            switch (op) {
                case '1': Queries.querySearchServices(conn);
                    break;
                case '2':
                    Queries.verFaturas(conn, nif, true); // faturas pagas
                    break;

                case '3':
                    Queries.verFaturas(conn, nif, false); // não faturas não pagas
                    break;
                case '4': Queries.verServicosPrestados(conn, nif); break;
                case 'Q': break;
                default: System.out.println("Opção inválida.");
            }

        } while (op != 'Q');
    }

    private static void adminMenu(Connection conn) {
        Scanner sc = new Scanner(System.in);
        char op;

        do {
            System.out.println("\n===== MENU ADMIN =====");
            System.out.println("1 - Selecionar Utilizador para Ver Dados");
            System.out.println("2 - Inserir novo Concelho");
            System.out.println("3 - Inserir nova Freguesia");
            System.out.println("4 - Inserir nova Pessoa");
            System.out.println("5 - Atualizar email de uma Pessoa");
            System.out.println("6 - Atualizar roles de uma Pessoa");
            System.out.println("7 - Remover uma Pessoa");
            System.out.println("Q - Logout");
            System.out.print("Opção: ");

            op = sc.next().toUpperCase().charAt(0);

            switch (op) {
                case '1':
                    System.out.print("NIF do utilizador: ");
                    String nif = sc.next();
                    Queries.verDadosUtilizador(conn, nif);
                    break;

                case '2': DataManipulation.insertConcelho(conn); break;
                case '3': DataManipulation.insertFreguesia(conn); break;
                case '4': DataManipulation.insertPessoa(conn); break;
                case '5': DataManipulation.updatePessoaEmail(conn); break;
                case '6': DataManipulation.updatePessoaRole(conn); break;
                case '7': DataManipulation.deletePessoa(conn); break;

                case 'Q': break;

                default:
                    System.out.println("Opção inválida.");
            }

        } while (op != 'Q');
    }
}
