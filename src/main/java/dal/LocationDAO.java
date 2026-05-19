package dal;

import model.Location;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LocationDAO {

    public List<Location> getAll() {
        List<Location> list = new ArrayList<>();
        String sql = "SELECT l.*, "
                   + "(SELECT COUNT(*) FROM motorbikes m WHERE m.location_id = l.id AND m.status='available') AS bike_count "
                   + "FROM locations l ORDER BY l.status DESC, l.id";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Location> getActive() {
        List<Location> list = new ArrayList<>();
        String sql = "SELECT l.*, "
                   + "(SELECT COUNT(*) FROM motorbikes m WHERE m.location_id = l.id AND m.status='available') AS bike_count "
                   + "FROM locations l WHERE l.status='active' ORDER BY l.id";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Location getById(int id) {
        String sql = "SELECT l.*, "
                   + "(SELECT COUNT(*) FROM motorbikes m WHERE m.location_id = l.id AND m.status='available') AS bike_count "
                   + "FROM locations l WHERE l.id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean insert(Location loc) {
        String sql = "INSERT INTO locations(name,city,address,phone,email,opening_hours,map_url,description,status,emoji,image_url) "
                   + "VALUES(?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, loc.getName());
            ps.setString(2, loc.getCity());
            ps.setString(3, loc.getAddress());
            ps.setString(4, loc.getPhone());
            ps.setString(5, loc.getEmail());
            ps.setString(6, loc.getOpeningHours());
            ps.setString(7, loc.getMapUrl());
            ps.setString(8, loc.getDescription());
            ps.setString(9, loc.getStatus() != null ? loc.getStatus() : "active");
            ps.setString(10, loc.getEmoji());
            ps.setString(11, loc.getImageUrl());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean update(Location loc) {
        String sql = "UPDATE locations SET name=?,city=?,address=?,phone=?,email=?,"
                   + "opening_hours=?,map_url=?,description=?,status=?,emoji=?,image_url=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, loc.getName());
            ps.setString(2, loc.getCity());
            ps.setString(3, loc.getAddress());
            ps.setString(4, loc.getPhone());
            ps.setString(5, loc.getEmail());
            ps.setString(6, loc.getOpeningHours());
            ps.setString(7, loc.getMapUrl());
            ps.setString(8, loc.getDescription());
            ps.setString(9, loc.getStatus());
            ps.setString(10, loc.getEmoji());
            ps.setString(11, loc.getImageUrl());
            ps.setInt(12, loc.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM locations WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    private Location map(ResultSet rs) throws SQLException {
        Location l = new Location();
        l.setId(rs.getInt("id"));
        l.setName(rs.getString("name"));
        l.setCity(rs.getString("city"));
        l.setAddress(rs.getString("address"));
        l.setPhone(rs.getString("phone"));
        l.setEmail(rs.getString("email"));
        l.setOpeningHours(rs.getString("opening_hours"));
        l.setMapUrl(rs.getString("map_url"));
        l.setDescription(rs.getString("description"));
        l.setStatus(rs.getString("status"));
        l.setEmoji(rs.getString("emoji"));
        try { l.setMotorbikeCount(rs.getInt("bike_count")); } catch (SQLException ignored) {}
        try { l.setImageUrl(rs.getString("image_url")); } catch (SQLException ignored) {}
        return l;
    }
}
