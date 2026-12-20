
package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnection {

    private static final String URL =
            System.getenv("DB_URL");

    private static final String USER =
            System.getenv("DB_USER");

    private static final String PASSWORD =
            System.getenv("DB_PASSWORD");

    public static Connection getConnection() {

        Connection con = null;

        try {
            if (URL == null || USER == null || PASSWORD == null) {
                throw new IllegalStateException(
                    "Database environment variables are missing"
                );
            }

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(URL, USER, PASSWORD);

            System.out.println("CONNECTION ESTABLISHED SUCCESSFULLY");

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("CONNECTION FAILED");
        }

        return con;
    }
}
