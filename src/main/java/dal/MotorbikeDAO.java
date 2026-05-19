package dal;

import model.Motorbike;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MotorbikeDAO {

    private static final String BASE_SQL =
        "SELECT m.*, c.name AS category_name " +
        "FROM motorbikes m JOIN categories c ON m.category_id = c.id ";

    private Motorbike map(ResultSet rs) throws SQLException {
        Motorbike m = new Motorbike();
        m.setId(rs.getInt("id"));
        m.setCategoryId(rs.getInt("category_id"));
        m.setCategoryName(rs.getString("category_name"));
        m.setName(rs.getString("name"));
        m.setBrand(rs.getString("brand"));
        m.setModel(rs.getString("model"));
        m.setYear(rs.getInt("year"));
        m.setLicensePlate(rs.getString("license_plate"));
        m.setPricePerDay(rs.getBigDecimal("price_per_day"));
        m.setStatus(rs.getString("status"));
        m.setImageUrl(rs.getString("image_url"));
        m.setDescription(rs.getString("description"));
        m.setFuelType(rs.getString("fuel_type"));
        int cc = rs.getInt("engine_cc");
        m.setEngineCc(rs.wasNull() ? null : cc);
        m.setCreatedAt(rs.getTimestamp("created_at"));
        m.setUpdatedAt(rs.getTimestamp("updated_at"));
        return m;
    }

    // ------------------------------------------------------------------ search / list
    public List<Motorbike> search(String keyword, Integer categoryId, String status,
                                   Double minPrice, Double maxPrice) {
        return search(keyword, categoryId, status, minPrice, maxPrice, null);
    }

    public List<Motorbike> search(String keyword, Integer categoryId, String status,
                                   Double minPrice, Double maxPrice, String sortBy) {
        StringBuilder sb = new StringBuilder(BASE_SQL + "WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sb.append("AND (m.name LIKE ? OR m.brand LIKE ? OR m.license_plate LIKE ?) ");
            String k = "%" + keyword.trim() + "%";
            params.add(k); params.add(k); params.add(k);
        }
        if (categoryId != null && categoryId > 0) {
            sb.append("AND m.category_id=? "); params.add(categoryId);
        }
        if (status != null && !status.isEmpty()) {
            sb.append("AND m.status=? "); params.add(status);
        }
        if (minPrice != null) { sb.append("AND m.price_per_day >= ? "); params.add(minPrice); }
        if (maxPrice != null) { sb.append("AND m.price_per_day <= ? "); params.add(maxPrice); }

        // Sort
        switch (sortBy == null ? "" : sortBy) {
            case "price_asc"  -> sb.append("ORDER BY m.price_per_day ASC");
            case "price_desc" -> sb.append("ORDER BY m.price_per_day DESC");
            case "name_asc"   -> sb.append("ORDER BY m.name ASC");
            case "name_desc"  -> sb.append("ORDER BY m.name DESC");
            case "newest"     -> sb.append("ORDER BY m.id DESC");
            default           -> sb.append("ORDER BY m.name ASC");
        }

        List<Motorbike> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sb.toString())) {
            for (int i = 0; i < params.size(); i++) ps.setObject(i + 1, params.get(i));
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Motorbike> findAvailable() {
        List<Motorbike> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(BASE_SQL + "WHERE m.status='available' ORDER BY m.name");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Motorbike> findAll() {
        List<Motorbike> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(BASE_SQL + "ORDER BY m.name");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Motorbike findById(int id) {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(BASE_SQL + "WHERE m.id=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    // ------------------------------------------------------------------ CRUD
    public boolean save(Motorbike m) {
        String sql = "INSERT INTO motorbikes(category_id,name,brand,model,year,license_plate," +
                     "price_per_day,status,image_url,description,fuel_type,engine_cc) VALUES(?,?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, m.getCategoryId());
            ps.setString(2, m.getName());
            ps.setString(3, m.getBrand());
            ps.setString(4, m.getModel());
            ps.setInt(5, m.getYear());
            ps.setString(6, m.getLicensePlate());
            ps.setBigDecimal(7, m.getPricePerDay());
            ps.setString(8, m.getStatus() == null ? "available" : m.getStatus());
            ps.setString(9, m.getImageUrl());
            ps.setString(10, m.getDescription());
            ps.setString(11, m.getFuelType() == null ? "gasoline" : m.getFuelType());
            if (m.getEngineCc() != null) ps.setInt(12, m.getEngineCc());
            else ps.setNull(12, Types.INTEGER);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean update(Motorbike m) {
        String sql = "UPDATE motorbikes SET category_id=?,name=?,brand=?,model=?,year=?," +
                     "license_plate=?,price_per_day=?,status=?,image_url=?,description=?," +
                     "fuel_type=?,engine_cc=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, m.getCategoryId());
            ps.setString(2, m.getName());
            ps.setString(3, m.getBrand());
            ps.setString(4, m.getModel());
            ps.setInt(5, m.getYear());
            ps.setString(6, m.getLicensePlate());
            ps.setBigDecimal(7, m.getPricePerDay());
            ps.setString(8, m.getStatus());
            ps.setString(9, m.getImageUrl());
            ps.setString(10, m.getDescription());
            ps.setString(11, m.getFuelType());
            if (m.getEngineCc() != null) ps.setInt(12, m.getEngineCc());
            else ps.setNull(12, Types.INTEGER);
            ps.setInt(13, m.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean updateStatus(int id, String status) {
        String sql = "UPDATE motorbikes SET status=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM motorbikes WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public int countByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM motorbikes WHERE status=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // ---- Aliases: tuong thich voi cac servlet cu (Ant version) ----
    public Motorbike getById(int id)           { return findById(id); }
    public java.util.List<Motorbike> getAll()  { return findAll(); }
    public java.util.List<Motorbike> getAvailable() { return findAvailable(); }
    public int countAll()                      { return countByStatus("available") + countByStatus("rented") + countByStatus("maintenance"); }
    public int countAvailable()                { return countByStatus("available"); }
    public boolean setStatus(int id, String s) { return updateStatus(id, s); }
    public boolean insert(Motorbike m)         { return save(m); }

}