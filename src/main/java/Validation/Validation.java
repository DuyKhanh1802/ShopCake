package validation;

import java.math.BigDecimal;
import java.util.regex.Pattern;

/**
 * Utility class for validation in web application
 * Contains all validation methods for forms, user input, etc.
 */
public class Validation {
    
    // ==================== REGEX PATTERNS ====================
    
    private static final String EMAIL_REGEX = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";
    private static final String PHONE_REGEX = "^0\\d{9}$";
    private static final String URL_REGEX = "^https?://.*";
    private static final String NAME_REGEX = "^[a-zA-Z ]+";
    
    // ==================== EMAIL VALIDATION ====================
    
    /**
     * Check if email format is valid
     */
    public static boolean isValidEmail(String email) {
        return email != null && Pattern.matches(EMAIL_REGEX, email);
    }
    
    /**
     * Validate email - returns error message or null if valid
     */
    public static String validateEmail(String email) {
        if (email == null || email.trim().isEmpty()) {
            return "Email không được để trống!";
        }
        if (!isValidEmail(email)) {
            return "Email không hợp lệ!";
        }
        return null; // Valid
    }
    
    // ==================== PASSWORD VALIDATION ====================
    
    /**
     * Validate password - returns error message or null if valid
     */
    public static String validatePassword(String password) {
        if (password == null || password.trim().isEmpty()) {
            return "Mật khẩu không được để trống!";
        }
        
        return null;
    }
    
    /**
     * Validate password match
     */
    public static String validatePasswordMatch(String password, String confirmPassword) {
        if (password == null || confirmPassword == null) {
            return "Mật khẩu không được để trống!";
        }
        if (!password.equals(confirmPassword)) {
            return "Mật khẩu xác nhận không khớp!";
        }
        return null;
    }
    
    // ==================== PHONE VALIDATION ====================
    
    /**
     * Check if phone format is valid (10 digits, starts with 0)
     */
    private static boolean isValidPhone(String phone) {
        return phone != null && Pattern.matches(PHONE_REGEX, phone);
    }
    
    /**
     * Validate phone - returns error message or null if valid
     */
    public static String validatePhone(String phone) {
        if (phone == null || phone.trim().isEmpty()) {
            return "Số điện thoại không được để trống!";
        }
        if (!isValidPhone(phone)) {
            return "Số điện thoại phải có 10 số và bắt đầu bằng 0!";
        }
        return null;
    }
    
    /**
     * Validate phone (optional - can be empty)
     */
    public static String validatePhoneOptional(String phone) {
        if (phone == null || phone.trim().isEmpty()) {
            return null; // Optional - OK if empty
        }
        if (!isValidPhone(phone)) {
            return "Số điện thoại phải có 10 số và bắt đầu bằng 0!";
        }
        return null;
    }
    
    // ==================== NAME VALIDATION ====================
    
    /**
     * Validate name with minimum length
     */
    public static String validateName(String name) {
        if (name == null || name.trim().isEmpty()) {
            return "Tên không được để trống!";
        }
        if (!isValidateName(name)) {
            return "Tên không hợp lệ phải chứa chữ";
        }
        return null;
    }
    
    /**
     * Validate name (default min 3 characters)
     */
    private static boolean isValidateName(String name) {
        return name != null && Pattern.matches(NAME_REGEX, name);
    }
    
    // ==================== PRICE VALIDATION ====================
    
    /**
     * Validate price - must be greater than 0
     */
    public static String validatePrice(BigDecimal price) {
        if (price == null) {
            return "Giá không được để trống!";
        }
        if (price.compareTo(BigDecimal.ZERO) <= 0) {
            return "Giá phải lớn hơn 0!";
        }
        return null;
    }
    
    /**
     * Validate price with max value
     */
    public static String validatePrice(BigDecimal price, BigDecimal maxPrice) {
        if (price == null) {
            return "Giá không được để trống!";
        }
        if (price.compareTo(BigDecimal.ZERO) <= 0) {
            return "Giá phải lớn hơn 0!";
        }
        if (price.compareTo(maxPrice) > 0) {
            return "Giá không được vượt quá " + maxPrice + "!";
        }
        return null;
    }
    
    // ==================== QUANTITY VALIDATION ====================
    
    /**
     * Validate quantity - must be >= 0
     */
    public static String validateQuantity(Integer quantity) {
        if (quantity == null) {
            return "Số lượng không được để trống!";
        }
        if (quantity < 0) {
            return "Số lượng không được âm!";
        }
        return null;
    }
    
    /**
     * Validate quantity - must be > 0
     */
    public static String validateQuantityGreaterThanZero(Integer quantity) {
        if (quantity == null) {
            return "Số lượng không được để trống!";
        }
        if (quantity <= 0) {
            return "Số lượng phải lớn hơn 0!";
        }
        return null;
    }
    
    /**
     * Validate quantity with range
     */
    public static String validateQuantityInRange(Integer quantity, int min, int max) {
        if (quantity == null) {
            return "Số lượng không được để trống!";
        }
        if (quantity < min || quantity > max) {
            return "Số lượng phải từ " + min + " đến " + max + "!";
        }
        return null;
    }
    
    // ==================== ADDRESS VALIDATION ====================
    
    /**
     * Validate address - min 10 characters
     */
    public static String validateAddress(String address) {
        if (address == null || address.trim().isEmpty()) {
            return "Địa chỉ không được để trống!";
        }
        if (address.trim().length() < 10) {
            return "Địa chỉ phải có ít nhất 10 ký tự!";
        }
        return null;
    }
    
    // ==================== URL VALIDATION ====================
    
    /**
     * Check if URL format is valid
     */
    public static boolean isValidUrl(String url) {
        return url != null && Pattern.matches(URL_REGEX, url);
    }
    
    /**
     * Validate URL - returns error message or null if valid
     */
    public static String validateUrl(String url) {
        if (url == null || url.trim().isEmpty()) {
            return "URL không được để trống!";
        }
        if (!isValidUrl(url)) {
            return "URL không hợp lệ! (Phải bắt đầu bằng http:// hoặc https://)";
        }
        return null;
    }
    
    // ==================== GENERAL TEXT VALIDATION ====================
    
    /**
     * Validate text is not empty
     */
    public static String validateNotEmpty(String text, String fieldName) {
        if (text == null || text.trim().isEmpty()) {
            return fieldName + " không được để trống!";
        }
        return null;
    }
    
    /**
     * Validate text with min length
     */
    public static String validateMinLength(String text, String fieldName, int minLength) {
        if (text == null || text.trim().isEmpty()) {
            return fieldName + " không được để trống!";
        }
        if (text.trim().length() < minLength) {
            return fieldName + " phải có ít nhất " + minLength + " ký tự!";
        }
        return null;
    }
    
    /**
     * Validate text with max length
     */
    public static String validateMaxLength(String text, String fieldName, int maxLength) {
        if (text != null && text.trim().length() > maxLength) {
            return fieldName + " không được vượt quá " + maxLength + " ký tự!";
        }
        return null;
    }
    
    // ==================== INTEGER VALIDATION ====================
    
    /**
     * Validate integer in range
     */
    public static String validateIntegerInRange(Integer value, String fieldName, int min, int max) {
        if (value == null) {
            return fieldName + " không được để trống!";
        }
        if (value < min || value > max) {
            return fieldName + " phải từ " + min + " đến " + max + "!";
        }
        return null;
    }
}