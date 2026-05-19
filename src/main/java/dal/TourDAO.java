package dal;

import model.Tour;
import model.TourBooking;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TourDAO {

    // ─── TOUR CRUD ───────────────────────────────────────────
    public List<Tour> getAll() {
        List<Tour> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM tours ORDER BY id DESC")) {
            while (rs.next()) list.add(mapTour(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Tour> getActive() {
        List<Tour> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM tours WHERE is_active=1 ORDER BY id")) {
            while (rs.next()) list.add(mapTour(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Tour getById(int id) {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM tours WHERE id=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapTour(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean insert(Tour t) {
        String sql = "INSERT INTO tours(name,description,duration,price_per_person,max_people,"
                   + "difficulty,start_location,itinerary,image_url,emoji,bg_color,rating,review_count,is_active) "
                   + "VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,1)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            setTourParams(ps, t);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean update(Tour t) {
        String sql = "UPDATE tours SET name=?,description=?,duration=?,price_per_person=?,max_people=?,"
                   + "difficulty=?,start_location=?,itinerary=?,image_url=?,emoji=?,bg_color=?,rating=?,"
                   + "review_count=?,is_active=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            setTourParams(ps, t);
            ps.setBoolean(14, t.isActive());
            ps.setInt(15, t.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean toggleActive(int id, boolean active) {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE tours SET is_active=? WHERE id=?")) {
            ps.setBoolean(1, active); ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean delete(int id) {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM tours WHERE id=?")) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    // ─── TOUR BOOKING ─────────────────────────────────────────
    public boolean createBooking(TourBooking b) {
        String sql = "INSERT INTO tour_bookings(tour_id,user_id,tour_date,number_of_people,"
                   + "total_price,status,notes,contact_name,contact_phone) VALUES(?,?,?,?,?,'pending',?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, b.getTourId());
            ps.setInt(2, b.getUserId());
            ps.setDate(3, b.getTourDate());
            ps.setInt(4, b.getNumberOfPeople());
            ps.setBigDecimal(5, b.getTotalPrice());
            ps.setString(6, b.getNotes());
            ps.setString(7, b.getContactName());
            ps.setString(8, b.getContactPhone());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public List<TourBooking> getBookingsByUser(int userId) {
        List<TourBooking> list = new ArrayList<>();
        String sql = "SELECT tb.*, t.name as tour_name, u.full_name, u.phone as u_phone "
                   + "FROM tour_bookings tb JOIN tours t ON tb.tour_id=t.id "
                   + "JOIN users u ON tb.user_id=u.id WHERE tb.user_id=? ORDER BY tb.id DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapBooking(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<TourBooking> getAllBookings() {
        List<TourBooking> list = new ArrayList<>();
        String sql = "SELECT tb.*, t.name as tour_name, u.full_name, u.phone as u_phone "
                   + "FROM tour_bookings tb JOIN tours t ON tb.tour_id=t.id "
                   + "JOIN users u ON tb.user_id=u.id ORDER BY tb.id DESC";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapBooking(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean updateBookingStatus(int id, String status) {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE tour_bookings SET status=? WHERE id=?")) {
            ps.setString(1, status); ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    // ─── MAPPING ──────────────────────────────────────────────
    private void setTourParams(PreparedStatement ps, Tour t) throws SQLException {
        ps.setString(1, t.getName());
        ps.setString(2, t.getDescription());
        ps.setString(3, t.getDuration());
        ps.setBigDecimal(4, t.getPricePerPerson());
        ps.setInt(5, t.getMaxPeople());
        ps.setString(6, t.getDifficulty());
        ps.setString(7, t.getStartLocation());
        ps.setString(8, t.getItinerary());
        ps.setString(9, t.getImageUrl());
        ps.setString(10, t.getEmoji());
        ps.setString(11, t.getBgColor());
        ps.setDouble(12, t.getRating());
        ps.setInt(13, t.getReviewCount());
    }

    private Tour mapTour(ResultSet rs) throws SQLException {
        Tour t = new Tour();
        t.setId(rs.getInt("id"));
        t.setName(rs.getString("name"));
        t.setDescription(rs.getString("description"));
        t.setDuration(rs.getString("duration"));
        t.setPricePerPerson(rs.getBigDecimal("price_per_person"));
        t.setMaxPeople(rs.getInt("max_people"));
        t.setDifficulty(rs.getString("difficulty"));
        t.setStartLocation(rs.getString("start_location"));
        t.setItinerary(rs.getString("itinerary"));
        t.setImageUrl(rs.getString("image_url"));
        t.setEmoji(rs.getString("emoji"));
        t.setBgColor(rs.getString("bg_color"));
        t.setRating(rs.getDouble("rating"));
        t.setReviewCount(rs.getInt("review_count"));
        t.setActive(rs.getBoolean("is_active"));
        return t;
    }

    private TourBooking mapBooking(ResultSet rs) throws SQLException {
        TourBooking b = new TourBooking();
        b.setId(rs.getInt("id"));
        b.setTourId(rs.getInt("tour_id"));
        b.setUserId(rs.getInt("user_id"));
        b.setTourDate(rs.getDate("tour_date"));
        b.setNumberOfPeople(rs.getInt("number_of_people"));
        b.setTotalPrice(rs.getBigDecimal("total_price"));
        b.setStatus(rs.getString("status"));
        b.setNotes(rs.getString("notes"));
        b.setContactName(rs.getString("contact_name"));
        b.setContactPhone(rs.getString("contact_phone"));
        b.setTourName(rs.getString("tour_name"));
        b.setUserFullName(rs.getString("full_name"));
        b.setUserPhone(rs.getString("u_phone"));
        Timestamp ts = rs.getTimestamp("created_at");
        if (ts != null) b.setCreatedAt(ts);
        return b;
    }
}