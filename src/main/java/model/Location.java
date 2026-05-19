package model;

public class Location {
    private int id;
    private String name;           // Hà Nội - Cầu Giấy
    private String city;           // Hà Nội | Hà Giang | Đà Nẵng | TP. Hồ Chí Minh
    private String address;        // Địa chỉ đầy đủ
    private String phone;
    private String email;
    private String openingHours;   // "07:00 - 21:00"
    private String mapUrl;         // Google Maps embed URL
    private String description;
    private String status;         // active | coming_soon
    private String emoji;          // 🏙️ 🏔️ 🌊 🌆
    private String imageUrl;         // ảnh đại diện cơ sở
    private int motorbikeCount;    // số xe hiện có (joined)

    public Location() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getOpeningHours() { return openingHours; }
    public void setOpeningHours(String openingHours) { this.openingHours = openingHours; }
    public String getMapUrl() { return mapUrl; }
    public void setMapUrl(String mapUrl) { this.mapUrl = mapUrl; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getEmoji() { return emoji; }
    public void setEmoji(String emoji) { this.emoji = emoji; }
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    public int getMotorbikeCount() { return motorbikeCount; }
    public void setMotorbikeCount(int motorbikeCount) { this.motorbikeCount = motorbikeCount; }

    public boolean isActive() { return "active".equals(status); }
}