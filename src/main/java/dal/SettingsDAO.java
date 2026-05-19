package dal;
import java.sql.*;

public class SettingsDAO {
    public String get(String key) {
        String sql = "SELECT setting_val FROM settings WHERE setting_key = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, key);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getString("setting_val");
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean set(String key, String value) {
        String sql = "UPDATE settings SET setting_val=?, updated_at=GETDATE() WHERE setting_key=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, value);
            ps.setString(2, key);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
}