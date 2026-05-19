package model;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Timestamp;

public class Booking {
    private int id;
    private int userId;
    private int motorbikeId;
    private Integer staffId;
    private Date startDate;
    private Date endDate;
    private BigDecimal totalPrice;
    private String status;        // pending|confirmed|ongoing|completed|cancelled
    private String pickupAddress;
    private String pickupLocation; // alias dung trong mot so servlet cu
    private String notes;
    private String staffNotes;
    private Timestamp createdAt;
    private Timestamp confirmedAt;
    private Timestamp returnedAt;

    // Insurance
    private Integer insuranceId;
    private String  insuranceName;
    private BigDecimal insuranceCost;

    // Joined fields
    private String userFullName;
    private String userPhone;
    private String userEmail;
    private String motorbikeName;
    private String motorbikeLicense;
    private BigDecimal motorbikePricePerDay;
    private String staffFullName;

    public Booking() {}

    // ---- Core ----
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getMotorbikeId() { return motorbikeId; }
    public void setMotorbikeId(int motorbikeId) { this.motorbikeId = motorbikeId; }

    public Integer getStaffId() { return staffId; }
    public void setStaffId(Integer staffId) { this.staffId = staffId; }

    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }

    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }

    public BigDecimal getTotalPrice() { return totalPrice; }
    public void setTotalPrice(BigDecimal totalPrice) { this.totalPrice = totalPrice; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getPickupAddress() { return pickupAddress; }
    public void setPickupAddress(String pickupAddress) { this.pickupAddress = pickupAddress; }

    /** Alias - mot so JSP/Servlet cu dung pickupLocation */
    public String getPickupLocation() {
        return pickupLocation != null ? pickupLocation : pickupAddress;
    }
    public void setPickupLocation(String pickupLocation) {
        this.pickupLocation = pickupLocation;
        if (this.pickupAddress == null) this.pickupAddress = pickupLocation;
    }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public String getStaffNotes() { return staffNotes; }
    public void setStaffNotes(String staffNotes) { this.staffNotes = staffNotes; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Timestamp getConfirmedAt() { return confirmedAt; }
    public void setConfirmedAt(Timestamp confirmedAt) { this.confirmedAt = confirmedAt; }

    public Timestamp getReturnedAt() { return returnedAt; }
    public void setReturnedAt(Timestamp returnedAt) { this.returnedAt = returnedAt; }

    // ---- Insurance ----
    public Integer getInsuranceId() { return insuranceId; }
    public void setInsuranceId(Integer insuranceId) { this.insuranceId = insuranceId; }

    public String getInsuranceName() { return insuranceName; }
    public void setInsuranceName(String insuranceName) { this.insuranceName = insuranceName; }

    public BigDecimal getInsuranceCost() { return insuranceCost; }
    public void setInsuranceCost(BigDecimal insuranceCost) { this.insuranceCost = insuranceCost; }

    // ---- Joined fields ----
    public String getUserFullName() { return userFullName; }
    public void setUserFullName(String userFullName) { this.userFullName = userFullName; }

    public String getUserPhone() { return userPhone; }
    public void setUserPhone(String userPhone) { this.userPhone = userPhone; }

    public String getUserEmail() { return userEmail; }
    public void setUserEmail(String userEmail) { this.userEmail = userEmail; }

    public String getMotorbikeName() { return motorbikeName; }
    public void setMotorbikeName(String motorbikeName) { this.motorbikeName = motorbikeName; }

    public String getMotorbikeLicense() { return motorbikeLicense; }
    public void setMotorbikeLicense(String motorbikeLicense) { this.motorbikeLicense = motorbikeLicense; }

    public BigDecimal getMotorbikePricePerDay() { return motorbikePricePerDay; }
    public void setMotorbikePricePerDay(BigDecimal motorbikePricePerDay) { this.motorbikePricePerDay = motorbikePricePerDay; }

    public String getStaffFullName() { return staffFullName; }
    public void setStaffFullName(String staffFullName) { this.staffFullName = staffFullName; }

    // ---- Helper methods ----
    public String getStatusLabel() {
        switch (status == null ? "" : status) {
            case "pending":   return "Chờ xác nhận";
            case "confirmed": return "Đã xác nhận";
            case "ongoing":   return "Đang thuê";
            case "completed": return "Hoàn thành";
            case "returned":  return "Đã trả xe";
            case "cancelled": return "Đã hủy";
            default:          return status;
        }
    }

    public String getStatusBadgeClass() {
        switch (status == null ? "" : status) {
            case "pending":   return "status-pending";
            case "confirmed": return "status-confirmed";
            case "ongoing":   return "status-ongoing";
            case "completed": return "status-completed";
            case "returned":  return "status-returned";
            case "cancelled": return "status-cancelled";
            default:          return "";
        }
    }

    public long getRentalDays() {
        if (startDate == null || endDate == null) return 0;
        long diff = endDate.getTime() - startDate.getTime();
        return Math.max(1, diff / (1000 * 60 * 60 * 24));
    }

    /** Tong tien bao hiem cho ca don thue */
    public boolean hasInsurance() {
        return insuranceId != null && insuranceId > 0;
    }
}