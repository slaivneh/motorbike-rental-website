package dal;

import model.Insurance;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class InsuranceDAO {

    public List<Insurance> getAllActive() {
        List<Insurance> list = new ArrayList<>();
        String sql = "SELECT * FROM insurance_packages WHERE is_active=1 ORDER BY price_per_day";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Insurance> getAll() {
        List<Insurance> list = new ArrayList<>();
        String sql = "SELECT * FROM insurance_packages ORDER BY price_per_day";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Insurance getById(int id) {
        String sql = "SELECT * FROM insurance_packages WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean insert(Insurance ins) {
        String sql = "INSERT INTO insurance_packages(name,description,price_per_day,coverage_details,is_active) VALUES(?,?,?,?,1)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, ins.getName());
            ps.setString(2, ins.getDescription());
            ps.setBigDecimal(3, ins.getPricePerDay());
            ps.setString(4, ins.getCoverageDetails());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean update(Insurance ins) {
        String sql = "UPDATE insurance_packages SET name=?,description=?,price_per_day=?,coverage_details=?,is_active=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, ins.getName());
            ps.setString(2, ins.getDescription());
            ps.setBigDecimal(3, ins.getPricePerDay());
            ps.setString(4, ins.getCoverageDetails());
            ps.setBoolean(5, ins.isActive());
            ps.setInt(6, ins.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean toggleActive(int id, boolean active) {
        String sql = "UPDATE insurance_packages SET is_active=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setBoolean(1, active);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    private Insurance map(ResultSet rs) throws SQLException {
        return new Insurance(
            rs.getInt("id"),
            rs.getString("name"),
            rs.getString("description"),
            rs.getBigDecimal("price_per_day"),
            rs.getString("coverage_details"),
            rs.getBoolean("is_active")
        );
    }
}