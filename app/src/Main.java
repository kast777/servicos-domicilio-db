/*Importante. Este código tem como base o código dado pelo professor em "JavaDemo" pelo  que
    o conteudo deste codigo não é da nossa total autoria.
*/

import java.io.BufferedReader;
import java.sql.*;
import java.util.Collections;
import java.util.Scanner;

public class Main {
    // SQLite constants
    private static final String DB_NAME_SQLITE = "db\\jdbcDemo.db";

    // MYSQL constants
    private static final String DB_SERVER_MYSQL = "lassuncao-server.com";
    private static final String DB_PORT_MYSQL = "3306";
    private static final String DB_NAME_MYSQL = "lassunca_BDDg06";
    private static final String DB_USER_MYSQL = "lassunca_Dg06";
    private static final String DB_PWD_MYSQL = "bjb.330.cfj";

    private static String[] menu = {
            "1 - Connect to SQLite",
            "2 - Connect to MySQL\n",
            "3 - Predefined Queries",
            "L - Login",
            "Q - Quit"
    };


    public static void main(String[] args) {
        Connection connection=null;
        char opMenu;
        while ((opMenu = getMenuOption(menu))!='Q') {
            switch(opMenu)
            {
                case '1':
                case '2': connection = getConnection(opMenu);
                    break;
                case '3':
                    if (connection == null) {
                        System.out.println("ERRO: Não existe ligação à Base de Dados.");
                        break;
                    }
                    Queries.runPredefinedQueries(connection);
                    break;
                case 'L':
                    if (connection == null) {
                        System.out.println("ERRO: Não existe ligação à Base de Dados.");
                        break;
                    }

                    Auth.AuthResult auth = Auth.authenticateUser(connection);
                    if (auth == null) {
                        break; // login falhou
                    }

                    String role = Auth.getUserRole(connection, auth.idUser, auth.nif);

                    Menus.runUserMenu(connection, auth.idUser, auth.nif, role);
                    break;

                default:
                    System.out.println("opção errada");
            }
        }
        System.out.println("Byebye!!!");
    }

    private static void create_table(Connection conn) {
        // Drop table TDemo if exists in the database
        execSQL(conn, "DROP TABLE IF EXISTS TDemo");

        // Create Table TDemo
        execSQL(conn, "CREATE TABLE TDemo(id INT PRIMARY KEY, value VARCHAR(20) NOT NULL)");
    }

    private static void insert_records(Connection conn, int n) {
        for (int i=1; i<=n; i++)
            execSQL(conn, "INSERT INTO TDemo(id,value) VALUES(" + i + ",'Demo Nº" + i + "')");
    }

    private static Connection getConnection(char option) {
        Connection conn=null;
        try {
            String conn_string = "";
            switch(option) {
                case '1':
                    conn_string = "jdbc:sqlite:" + DB_NAME_SQLITE;
                    conn = DriverManager.getConnection(conn_string);
                    break;
                case '2':
                    conn_string = "jdbc:mysql://" + DB_SERVER_MYSQL + ":" + DB_PORT_MYSQL + "/"+ DB_NAME_MYSQL
                            + "?useSSL=false" + "&allowPublicKeyRetrieval=true" + "&serverTimezone=Europe/Lisbon";
                    conn = DriverManager.getConnection(conn_string, DB_USER_MYSQL, DB_PWD_MYSQL);
                    System.out.println("Connection done!!! (So Cool!!!)\n");
                    break;
                default:
                    System.out.println("Opção errada");
            }
        } catch(SQLException e) {
            System.out.println(e.getMessage());
        } ;
        return conn;
    }

    private static char getMenuOption(String menu[])
    {
        for (int i=0; i<menu.length; i++)
            System.out.printf("\t%s\n",menu[i]);
        System.out.println("\n\tOpção: ");

        Scanner scanner = new Scanner(System.in);  // Create a Scanner object

        String option = scanner.next();  // Read user input
        scanner.nextLine();              // Consume \n
        return (option.substring(0,1).toUpperCase().charAt(0));
    }


    // Executes a (non SELECT) statement in the connection and returns if it was a success!!!
    private static boolean execSQL(Connection conn, String sql) {
        try {
            Statement stmt = conn.createStatement();
            stmt.executeUpdate(sql);
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private static void show_records(Connection conn, String query) {
        try(
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(query);
        ) {

            // Obter o nomes dos campos
            ResultSetMetaData meta = rs.getMetaData();
            int nCols = meta.getColumnCount();
            String header[] = new String[nCols];
            System.out.println(String.join("",  String.join("", Collections.nCopies(nCols, "+----------------------"))+"+"));
            for (int indexCol=0; indexCol<nCols; indexCol++) {
                header[indexCol] = meta.getColumnName(indexCol+1);
                System.out.print(String.format("| %-20s ", header[indexCol]));
            }
            System.out.println("|");
            System.out.println(String.join("",  String.join("", Collections.nCopies(nCols, "+----------------------"))+"+"));

            // Para cada um dos registos
            while(rs.next()){
                for (int indexCol=0; indexCol<nCols; indexCol++) {
                    System.out.print(String.format("| %-20s ", rs.getString(indexCol+1)));
                }
                System.out.println("|");
                System.out.println(String.join("",  String.join("", Collections.nCopies(nCols, "+----------------------"))+"+"));

            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

}
