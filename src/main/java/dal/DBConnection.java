package dal;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // ============================================================
    // SQL SERVER — thay đổi các giá trị bên dưới cho phù hợp
    // ============================================================
    private static final String SERVER   = "localhost";      // hoặc localhost\SQLEXPRESS
    private static final String PORT     = "1433";
    private static final String DATABASE = "motorbike_rental";
    private static final String USER     = "sa";             // username SQL Server của bạn
    private static final String PASSWORD = "123";         // password SQL Server của bạn

    private static final String URL =
        "jdbc:sqlserver://" + SERVER + ":" + PORT + ";"
        + "databaseName=" + DATABASE + ";"
        + "encrypt=false;"
        + "trustServerCertificate=true;";

    static {
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("SQL Server Driver not found!", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    public static void close(AutoCloseable... resources) {
        for (AutoCloseable r : resources) {
            if (r != null) {
                try { r.close(); } catch (Exception ignored) {}
            }
        }
    }
}
