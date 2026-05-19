package model;

import java.math.BigDecimal;

public class Insurance {
    private int id;
    private String name;           // Cơ bản | Nâng cao | Toàn diện
    private String description;
    private BigDecimal pricePerDay;
    private String coverageDetails; // JSON-like string mô tả quyền lợi
    private boolean isActive;

    public Insurance() {}

    public Insurance(int id, String name, String description, BigDecimal pricePerDay,
                     String coverageDetails, boolean isActive) {
        this.id = id; this.name = name; this.description = description;
        this.pricePerDay = pricePerDay; this.coverageDetails = coverageDetails;
        this.isActive = isActive;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public BigDecimal getPricePerDay() { return pricePerDay; }
    public void setPricePerDay(BigDecimal pricePerDay) { this.pricePerDay = pricePerDay; }
    public String getCoverageDetails() { return coverageDetails; }
    public void setCoverageDetails(String coverageDetails) { this.coverageDetails = coverageDetails; }
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
}