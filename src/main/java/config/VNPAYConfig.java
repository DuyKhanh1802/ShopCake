package config;

import jakarta.servlet.http.HttpServletRequest;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.*;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

public class VNPAYConfig {

//    public static final String vnp_TmnCode = "SWQ5COEE";
//    public static final String vnp_HashSecret = "0GGPQSSTKJUOEZ1HN1J49HYLQ96531Y3";
//    public static final String vnp_PayUrl = "https://sandbox.vnpayment.vn/paymentv2/vpcpay.html";
//    public static final String vnp_ReturnUrl = "http://localhost:8080/shopcake/payment/vnpay-return";
//    public static final String vnp_Version = "2.1.0";
//    public static final String vnp_Command = "pay";
//    public static final String vnp_OrderType = "other";
//    public static final String vnp_Locale = "vn";
//    public static final String vnp_CurrCode = "VND";
//
//    public static String getIpAddress(HttpServletRequest request) {
//        String ip = request.getHeader("X-FORWARDED-FOR");
//        if (ip == null || ip.length() == 0) {
//            ip = request.getRemoteAddr();
//        }
//        if (ip.equals("0:0:0:0:0:0:0:1")) {
//            ip = "127.0.0.1";
//        }
//        return ip;
//    }
//
//    /**
//     * ⭐ Build Hash Data - CÓ URL ENCODE
//     * Dùng để tính secure hash
//     */
//    public static String hashAllFields(Map<String, String> fields) {
//    fields.remove("vnp_SecureHash");
//    fields.remove("vnp_SecureHashType");
//
//    List<String> fieldNames = new ArrayList<>(fields.keySet());
//    Collections.sort(fieldNames);
//
//    StringBuilder hashData = new StringBuilder();
//
//    for (String fieldName : fieldNames) {
//        String fieldValue = fields.get(fieldName);
//
//        if (fieldValue != null && fieldValue.length() > 0) {
//
//            hashData.append(fieldName); // ❌ KHÔNG encode
//            hashData.append('=');
//            hashData.append(fieldValue); // ❌ KHÔNG encode
//            hashData.append('&');
//        }
//    }
//
//    if (hashData.length() > 0) {
//        hashData.deleteCharAt(hashData.length() - 1);
//    }
//
//    return hashData.toString();
//}
//
//    /**
//     * ⭐ Build Query String - CÓ URL ENCODE
//     * Dùng để build payment URL
//     * @param params
//     * @param params
//     * @param params
//     */
//    /**
// * ⭐ Build Query String - CÓ URL ENCODE
// * Dùng để build payment URL
// */
//public static String buildQueryString(Map<String, String> params) {
//    List<String> fieldNames = new ArrayList<>(params.keySet());
//    Collections.sort(fieldNames);
//    
//    StringBuilder query = new StringBuilder();
//    try {
//        for (String fieldName : fieldNames) {
//            String fieldValue = params.get(fieldName);
//            if (fieldValue != null && fieldValue.length() > 0) {
//                query.append(URLEncoder.encode(fieldName, StandardCharsets.UTF_8.toString()));
//                query.append('=');
//                query.append(URLEncoder.encode(fieldValue, StandardCharsets.UTF_8.toString()));
//                query.append('&');
//            }
//        }
//        
//        // Xóa dấu & cuối cùng
//        if (query.length() > 0) {
//            query.deleteCharAt(query.length() - 1);
//        }
//    } catch (Exception e) {
//        e.printStackTrace();
//    }
//    
//    return query.toString();
//}
//
//    /**
//     * HMAC SHA-512
//     */
//    public static String hmacSHA512(String key, String data) {
//        try {
//            Mac hmac512 = Mac.getInstance("HmacSHA512");
//            SecretKeySpec secretKey = new SecretKeySpec(
//                    key.getBytes(StandardCharsets.UTF_8), "HmacSHA512");
//            hmac512.init(secretKey);
//            byte[] result = hmac512.doFinal(data.getBytes(StandardCharsets.UTF_8));
//
//            StringBuilder sb = new StringBuilder();
//            for (byte b : result) {
//                sb.append(String.format("%02x", b));
//            }
//            return sb.toString();
//        } catch (Exception e) {
//            throw new RuntimeException("Error creating HMAC SHA-512", e);
//        }
//    }
//    
//    /**
// * ⭐ Build Query String - CÓ URL ENCODE
// * Dùng để build payment URL
// */
    // ================== ĐIỀN VÀO ĐÂY ==================
    public static final String vnp_TmnCode = "SWQ5COEE";    // <- Điền từ email
    public static final String vnp_HashSecret = "0GGPQSSTKJUOEZ1HN1J49HYLQ96531Y3"; // <- Điền từ email
    // ===================================================

    public static final String vnp_PayUrl = "https://sandbox.vnpayment.vn/paymentv2/vpcpay.html";
    public static final String vnp_ReturnUrl = "http://localhost:8080/shopcake/payment/vnpay/return";
    public static final String vnp_Version = "2.1.0";
    public static final String vnp_Command = "pay";

   public static String getIpAddress(HttpServletRequest request) {

    String ip = request.getHeader("X-FORWARDED-FOR");

    if (ip == null || ip.isEmpty()) {
        ip = request.getRemoteAddr();
    }

    if ("0:0:0:0:0:0:0:1".equals(ip)) {
        ip = "127.0.0.1";
    }

    return ip;
}

    public static String getCurrentDateTime() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        return sdf.format(new Date());
    }

    public static String getExpireDateTime(int minutes) {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.MINUTE, minutes);
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        return sdf.format(cal.getTime());
    }

   public static String buildHashData(Map<String, String> params) {

    params.remove("vnp_SecureHash");
    params.remove("vnp_SecureHashType");

    List<String> fieldNames = new ArrayList<>(params.keySet());
    Collections.sort(fieldNames);

    StringBuilder hashData = new StringBuilder();

    for (String fieldName : fieldNames) {

        String fieldValue = params.get(fieldName);

        if (fieldValue != null && fieldValue.length() > 0) {

            hashData.append(fieldName);
            hashData.append('=');
            hashData.append(fieldValue);
            hashData.append('&');
        }
    }

    if (hashData.length() > 0) {
        hashData.deleteCharAt(hashData.length() - 1);
    }

    return hashData.toString();
}

    public static String buildQueryString(Map<String, String> params) {
        List<String> fieldNames = new ArrayList<>(params.keySet());
        Collections.sort(fieldNames);

        StringBuilder query = new StringBuilder();
        try {
            for (String fieldName : fieldNames) {
                String fieldValue = params.get(fieldName);
                if (fieldValue != null && !fieldValue.isEmpty()) {
                    query.append(URLEncoder.encode(fieldName, StandardCharsets.UTF_8.toString()));
                    query.append('=');
                    query.append(URLEncoder.encode(fieldValue, StandardCharsets.UTF_8.toString()));
                    query.append('&');
                }
            }
            if (query.length() > 0) {
                query.deleteCharAt(query.length() - 1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return query.toString();
    }

    public static String hmacSHA512(String key, String data) {
        try {
            Mac hmac512 = Mac.getInstance("HmacSHA512");
            SecretKeySpec secretKey = new SecretKeySpec(
                    key.getBytes(StandardCharsets.UTF_8), "HmacSHA512");
            hmac512.init(secretKey);
            byte[] result = hmac512.doFinal(data.getBytes(StandardCharsets.UTF_8));

            StringBuilder sb = new StringBuilder();
            for (byte b : result) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (Exception e) {
            throw new RuntimeException("Error creating HMAC SHA-512", e);
        }
    }
}
