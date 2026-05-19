package model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Motorbike {
    private int id;
    private int categoryId;
    private String categoryName;   // join từ categories
    private String name;
    private String brand;
    private String model;
    private int year;
    private String licensePlate;
    private BigDecimal pricePerDay;
    private String status;         // available | rented | maintenance
    private String imageUrl;
    private String description;
    private String fuelType;       // gasoline | electric
    private Integer engineCc;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public Motorbike() {}

    // ---- Getters & Setters ----
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }

    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }

    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }

    public int getYear() { return year; }
    public void setYear(int year) { this.year = year; }

    public String getLicensePlate() { return licensePlate; }
    public void setLicensePlate(String licensePlate) { this.licensePlate = licensePlate; }

    public BigDecimal getPricePerDay() { return pricePerDay; }
    public void setPricePerDay(BigDecimal pricePerDay) { this.pricePerDay = pricePerDay; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getFuelType() { return fuelType; }
    public void setFuelType(String fuelType) { this.fuelType = fuelType; }

    public Integer getEngineCc() { return engineCc; }
    public void setEngineCc(Integer engineCc) { this.engineCc = engineCc; }
    /** Alias dung trong JSP: ${bike.cc} */
    public Integer getCc() { return engineCc; }
    public void setCc(Integer cc) { this.engineCc = cc; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    public boolean isAvailable()    { return "available".equals(status); }
    public boolean isRented()       { return "rented".equals(status); }
    public boolean isMaintenance()  { return "maintenance".equals(status); }

    public String getStatusLabel() {
        switch (status == null ? "" : status) {
            case "available":    return "Còn xe";
            case "rented":       return "Đang thuê";
            case "maintenance":  return "Bảo dưỡng";
            default:             return status;
        }
    }

    public String getStatusBadge() {
        switch (status == null ? "" : status) {
            case "available":    return "badge-available";
            case "rented":       return "badge-rented";
            case "maintenance":  return "badge-maintenance";
            default:             return "badge-secondary";
        }
    }
}