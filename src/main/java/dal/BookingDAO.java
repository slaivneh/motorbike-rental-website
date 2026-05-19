package dal;

import model.Booking;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    private static final String BASE_SQL
            = "SELECT b.*, "
            + "  u.full_name AS user_full_name, u.phone AS user_phone, u.email AS user_email, "
            + "  m.name AS motorbike_name, m.license_plate AS motorbike_license, m.price_per_day AS motorbike_price_per_day, "
            + "  s.full_name AS staff_full_name "
            + "FROM bookings b "
            + "JOIN users u ON b.user_id = u.id "
            + "JOIN motorbikes m ON b.motorbike_id = m.id "
            + "LEFT JOIN users s ON b.staff_id = s.id ";

    private Booking map(ResultSet rs) throws SQLException {
        Booking b = new Booking();
        b.setId(rs.getInt("id"));
        b.setUserId(rs.getInt("user_id"));
        b.setMotorbikeId(rs.getInt("motorbike_id"));
        int sid = rs.getInt("staff_id");
        b.setStaffId(rs.wasNull() ? null : sid);
        b.setStartDate(rs.getDate("start_date"));
        b.setEndDate(rs.getDate("end_date"));
        b.setTotalPrice(rs.getBigDecimal("total_price"));
        b.setStatus(rs.getString("status"));
        b.setPickupAddress(rs.getString("pickup_address"));
        b.setNotes(rs.getString("notes"));
        b.setStaffNotes(rs.getString("staff_notes"));
        b.setCreatedAt(rs.getTimestamp("created_at"));
        b.setConfirmedAt(rs.getTimestamp("confirmed_at"));
        b.setReturnedAt(rs.getTimestamp("returned_at"));
        b.setUserFullName(rs.getString("user_full_name"));
        b.setUserPhone(rs.getString("user_phone"));
        b.setUserEmail(rs.getString("user_email"));
        b.setMotorbikeName(rs.getString("motorbike_name"));
        b.setMotorbikeLicense(rs.getString("motorbike_license"));
        b.setMotorbikePricePerDay(rs.getBigDecimal("motorbike_price_per_day"));
        b.setStaffFullName(rs.getString("staff_full_name"));
        return b;
    }

    // ------------------------------------------------------------------ create
    public boolean create(Booking b) {
        String sql = "INSERT INTO bookings(user_id,motorbike_id,start_date,end_date,total_price,status,pickup_address,notes,insurance_id,insurance_cost) "
                + "VALUES(?,?,?,?,?,'pending',?,?,?,?)";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, b.getUserId());
            ps.setInt(2, b.getMotorbikeId());
            ps.setDate(3, b.getStartDate());
            ps.setDate(4, b.getEndDate());
            ps.setBigDecimal(5, b.getTotalPrice());
            ps.setString(6, b.getPickupAddress());
            ps.setString(7, b.getNotes());
            // insurance (nullable)
            if (b.getInsuranceId() != null && b.getInsuranceId() > 0) {
                ps.setInt(8, b.getInsuranceId());
                ps.setBigDecimal(9, b.getInsuranceCost());
            } else {
                ps.setNull(8, java.sql.Types.INTEGER);
                ps.setNull(9, java.sql.Types.DECIMAL);
            }
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ------------------------------------------------------------------ find
    public List<Booking> findByUser(int userId) {
        List<Booking> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(BASE_SQL + "WHERE b.user_id=? ORDER BY b.created_at DESC")) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(map(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Booking findById(int id) {
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(BASE_SQL + "WHERE b.id=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return map(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Booking> findAll(String keyword, String status) {
        StringBuilder sb = new StringBuilder(BASE_SQL + "WHERE 1=1 ");
        List<Object> params = new ArrayList<>();
        if (keyword != null && !keyword.trim().isEmpty()) {
            sb.append("AND (u.full_name LIKE ? OR u.phone LIKE ? OR m.license_plate LIKE ?) ");
            String k = "%" + keyword.trim() + "%";
            params.add(k);
            params.add(k);
            params.add(k);
        }
        if (status != null && !status.isEmpty()) {
            sb.append("AND b.status=? ");
            params.add(status);
        }
        sb.append("ORDER BY b.created_at DESC");

        List<Booking> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sb.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(map(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Booking> findOngoing() {
        List<Booking> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(BASE_SQL + "WHERE b.status='ongoing' ORDER BY b.start_date"); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(map(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // ------------------------------------------------------------------ status transitions
    // SQL Server: GETDATE() thay vi NOW()
    public boolean confirm(int bookingId, int staffId) {
        String sql = "UPDATE bookings SET status='confirmed', staff_id=?, confirmed_at=GETDATE() WHERE id=? AND status='pending'";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, staffId);
            ps.setInt(2, bookingId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean startRental(int bookingId) {
        String sql = "UPDATE bookings SET status='ongoing' WHERE id=? AND status='confirmed'";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean completeReturn(int bookingId, int staffId, String staffNotes) {
        String sql = "UPDATE bookings SET status='completed', returned_at=GETDATE(), staff_id=?, staff_notes=? WHERE id=? AND status='ongoing'";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, staffId);
            ps.setString(2, staffNotes);
            ps.setInt(3, bookingId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cancel(int bookingId, int userId) {
        String sql = "UPDATE bookings SET status='cancelled' WHERE id=? AND user_id=? AND status IN('pending','confirmed')";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cancelByAdmin(int bookingId) {
        String sql = "UPDATE bookings SET status='cancelled' WHERE id=? AND status IN('pending','confirmed')";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ------------------------------------------------------------------ check availability
    public boolean isMotorbikeBooked(int motorbikeId, java.sql.Date start, java.sql.Date end) {
        String sql = "SELECT id FROM bookings WHERE motorbike_id=? AND status IN('confirmed','ongoing') "
                + "AND NOT (end_date < ? OR start_date > ?)";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, motorbikeId);
            ps.setDate(2, start);
            ps.setDate(3, end);
            return ps.executeQuery().next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ------------------------------------------------------------------ stats
    public int countAll() {
        try (Connection c = DBConnection.getConnection(); Statement st = c.createStatement(); ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM bookings")) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int countByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM bookings WHERE status=?";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // SQL Server: ISNULL thay vi COALESCE, GETDATE() thay vi NOW(), MONTH/YEAR ok
    public double totalRevenue() {
        String sql = "SELECT ISNULL(SUM(total_price),0) FROM bookings WHERE status='completed'";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public double revenueThisMonth() {
        String sql = "SELECT ISNULL(SUM(total_price),0) FROM bookings "
                + "WHERE status='completed' "
                + "  AND MONTH(returned_at)=MONTH(GETDATE()) "
                + "  AND YEAR(returned_at)=YEAR(GETDATE())";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // ---- Aliases: tuong thich voi cac servlet (Ant + insurance) ----
    public Booking getById(int id) {
        return findById(id);
    }

    public java.util.List<Booking> getAll() {
        return findAll(null, null);
    }

    public java.util.List<Booking> getByUserId(int uid) {
        return findByUser(uid);
    }

    public boolean insert(Booking b) {
        return create(b);
    }

    public boolean updateStatus(int id, String status) {
        switch (status) {
            case "confirmed":
                return confirm(id, 0);
            case "ongoing":
                return startRental(id);
            case "returned":
                return completeReturn(id, 0, null);
            case "cancelled":
                return cancelByAdmin(id);
            default:
                return cancelByAdmin(id);
        }
    }

    public boolean updateInsurance(int bookingId, Integer insId,
            java.math.BigDecimal insCost,
            java.math.BigDecimal newTotal) {
        String sql = "UPDATE bookings SET insurance_id=?,insurance_cost=?,total_price=? WHERE id=?";
        try (java.sql.Connection c = DBConnection.getConnection(); java.sql.PreparedStatement ps = c.prepareStatement(sql)) {
            if (insId != null && insId > 0) {
                ps.setInt(1, insId);
                ps.setBigDecimal(2, insCost);
            } else {
                ps.setNull(1, java.sql.Types.INTEGER);
                ps.setNull(2, java.sql.Types.DECIMAL);
            }
            ps.setBigDecimal(3, newTotal);
            ps.setInt(4, bookingId);
            return ps.executeUpdate() > 0;
        } catch (java.sql.SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

}
