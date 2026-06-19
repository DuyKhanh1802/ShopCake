package controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import service.ProductsService;
import model.Products;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.*;
import java.util.stream.Collectors;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Chatbot AI Controller - Tư vấn sản phẩm thông minh
 */
@RestController
@RequestMapping("/api/chatbot")
public class ChatbotController {

    @Autowired
    private ProductsService productsService;

    // ✅ API KEY GEMINI - Thay bằng key của bạn
    private static final String GEMINI_API_KEY = "AIzaSyCQ7iyEBjCViXKUaxFUBeDl8yaV5t1ReGE";

    // Memory lưu lịch sử chat
    private final Map<String, List<String>> conversationMemory = new HashMap<>();

    /**
     * ============================= CHAT ENDPOINT POST /api/chatbot/chat
     * =============================
     */
    @PostMapping("/chat")
    public Map<String, Object> chat(@RequestBody Map<String, String> request) {

        System.out.println("=== CHATBOT REQUEST ===");

        String userMessage = request.get("message");
        System.out.println("User message: " + userMessage);

        if (userMessage == null || userMessage.trim().isEmpty()) {
            return Map.of(
                    "success", false,
                    "response", "Vui lòng nhập câu hỏi!"
            );
        }

        try {
            // 1. Lấy tất cả sản phẩm
            List<Products> allProducts = productsService.findAll();
            System.out.println("Total products: " + allProducts.size());

            // 2. Lọc sản phẩm theo nhu cầu
            List<Products> filteredProducts = filterProducts(allProducts, userMessage);
            System.out.println("Filtered products: " + filteredProducts.size());

            // 3. Build context từ sản phẩm
            String context = buildContext(filteredProducts);
            System.out.println("Context built: " + context.substring(0, Math.min(100, context.length())));

            // 4. Build conversation history
            String history = buildConversationHistory("defaultUser");

            // 5. Build prompt
            String prompt = buildPrompt(context, history, userMessage);

            // 6. Call Gemini AI
            String aiResponse = callGemini(prompt);
            System.out.println("AI Response: " + aiResponse.substring(0, Math.min(100, aiResponse.length())));

            // 7. Save to memory
            saveToMemory("defaultUser", userMessage, aiResponse);

            System.out.println("=== SUCCESS ===");

            return Map.of(
                    "success", true,
                    "response", aiResponse
            );

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("=== ERROR: " + e.getMessage() + " ===");

            return Map.of(
                    "success", false,
                    "response", "⚠️ Xin lỗi, hệ thống AI đang gặp lỗi. Vui lòng thử lại sau!"
            );
        }
    }

    /**
     * ============================= LỌC SẢN PHẨM THEO KEYWORD
     * =============================
     */
    private List<Products> filterProducts(List<Products> products, String userMessage) {

        String msg = userMessage.toLowerCase();

        // ✅ PHÂN TÍCH NGÂN SÁCH
        int minPrice = 0;
        int maxPrice = Integer.MAX_VALUE;

        if (msg.contains("dưới 200k") || msg.contains("dưới 200")) {
            maxPrice = 200000;
        } else if (msg.contains("200k - 400k") || msg.contains("200-400")) {
            minPrice = 200000;
            maxPrice = 400000;
        } else if (msg.contains("400k - 700k") || msg.contains("400-700")) {
            minPrice = 400000;
            maxPrice = 700000;
        } else if (msg.contains("trên 700k") || msg.contains("trên 700")) {
            minPrice = 700000;
        }

        final int finalMinPrice = minPrice;
        final int finalMaxPrice = maxPrice;

        // Lọc theo giá TRƯỚC
        List<Products> priceFiltered = products.stream()
                .filter(p -> {
                    double price = p.getPrice().doubleValue();
                    return price >= finalMinPrice && price <= finalMaxPrice;
                })
                .collect(Collectors.toList());

        // Nếu lọc giá không ra gì → dùng toàn bộ
        List<Products> workingList = priceFiltered.isEmpty() ? products : priceFiltered;

        // ✅ KEYWORD MATCHING
        Map<String, String[]> keywordMap = new LinkedHashMap<>();
        keywordMap.put("sinh nhật", new String[]{"sinh nhật", "birthday", "kem"});
        keywordMap.put("socola", new String[]{"socola", "chocolate", "sô cô la"});
        keywordMap.put("trái cây", new String[]{"trái cây", "fruit", "dâu", "xoài"});
        keywordMap.put("kem", new String[]{"kem", "cream"});
        keywordMap.put("phô mai", new String[]{"phô mai", "cheese"});
        keywordMap.put("bông lan", new String[]{"bông lan", "sponge"});

        List<Products> result = new ArrayList<>();

        for (Products p : workingList) {
            String productName = p.getProductName().toLowerCase();
            String categoryName = p.getCategoryId().getCategoryName().toLowerCase();

            // Check keyword match
            for (Map.Entry<String, String[]> entry : keywordMap.entrySet()) {
                String[] keywords = entry.getValue();

                for (String keyword : keywords) {
                    if (msg.contains(keyword)
                            && (productName.contains(keyword) || categoryName.contains(keyword))) {
                        if (!result.contains(p)) {
                            result.add(p);
                        }
                    }
                }
            }
        }

        // Nếu không match keyword → trả về top 6 từ workingList
        if (result.isEmpty()) {
            return workingList.stream()
                    .limit(6)
                    .collect(Collectors.toList());
        }

        // Giới hạn tối đa 6 sản phẩm
        return result.stream()
                .limit(6)
                .collect(Collectors.toList());
    }

    /**
     * ============================= BUILD CONTEXT =============================
     */
    private String buildContext(List<Products> products) {

        StringBuilder sb = new StringBuilder();

        for (Products p : products) {
            sb.append("- Tên: ")
                    .append(p.getProductName())
                    .append(" | Loại: ")
                    .append(p.getCategoryId().getCategoryName())
                    .append(" | Giá: ")
                    .append(String.format("%,.0f", p.getPrice()))
                    .append("đ\n");
        }

        return sb.toString();
    }

    /**
     * ============================= BUILD PROMPT =============================
     */
    private String buildPrompt(String context, String history, String userMessage) {
        return "Bạn là chuyên gia tư vấn bánh của Sweet Bakery.\n\n"
                + "## NHIỆM VỤ\n"
                + "Dựa trên nhu cầu khách hàng, gợi ý 2-3 sản phẩm PHÙ HỢP NHẤT.\n\n"
                + "## QUY TẮC QUAN TRỌNG\n"
                + "1. CHỈ gợi ý sản phẩm có trong danh sách bên dưới\n"
                + "2. KHÔNG tự bịa tên sản phẩm mới\n"
                + "3. Ưu tiên lọc: Ngân sách → Vị → Dịp\n"
                + "4. Mỗi sản phẩm: Tên + Giá + Lý do phù hợp (1-2 câu)\n"
                + "5. Kết thúc bằng câu hỏi để tư vấn sâu hơn\n"
                + "6. Trả lời ĐẦY ĐỦ, không bị cắt giữa chừng\n"
                + "7. Dùng emoji: 🎂🍰💰✨\n"
                + "8. Ngắn gọn, thân thiện, chuyên nghiệp\n\n"
                + "## LỊCH SỬ HỘI THOẠI\n"
                + (history.isEmpty() ? "(chưa có)" : history) + "\n\n"
                + "## DANH SÁCH SẢN PHẨM CÓ SẴN\n"
                + context + "\n\n"
                + "## NHU CẦU KHÁCH HÀNG\n"
                + userMessage + "\n\n"
                + "Hãy tư vấn ngay (TỐI ĐA 150 từ):";
    }

    /**
     * ============================= CALL GEMINI API
     * =============================
     */
    private String callGemini(String fullPrompt) throws Exception {

        JSONObject body = new JSONObject();

        JSONArray parts = new JSONArray();
        parts.put(new JSONObject().put("text", fullPrompt));

        JSONArray contents = new JSONArray();
        contents.put(new JSONObject().put("parts", parts));

        body.put("contents", contents);

        // ✅ Config để tránh bị cắt câu
        body.put("generationConfig", new JSONObject()
                .put("temperature", 0.7)
                .put("maxOutputTokens", 2048)
                .put("topP", 0.9)
                .put("topK", 40)
        );

        HttpClient client = HttpClient.newHttpClient();

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(
                        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=" + GEMINI_API_KEY
                ))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(body.toString()))
                .build();

        HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());

        System.out.println("Gemini status: " + response.statusCode());

        if (response.statusCode() != 200) {
            System.out.println("Gemini error: " + response.body());
            throw new RuntimeException("Gemini API error: " + response.body());
        }

        JSONObject json = new JSONObject(response.body());

        JSONArray candidates = json.optJSONArray("candidates");

        if (candidates == null || candidates.length() == 0) {
            return "Xin lỗi, AI đang bận. Vui lòng thử lại sau! 😊";
        }

        JSONObject candidate = candidates.getJSONObject(0);

        // Check finish reason
        String finishReason = candidate.optString("finishReason", "");
        System.out.println("Finish reason: " + finishReason);

        // Check content
        if (!candidate.has("content")) {
            return "Xin lỗi, AI không thể trả lời câu này. Bạn thử hỏi cách khác nhé! 😊";
        }

        JSONArray partsArray = candidate
                .getJSONObject("content")
                .getJSONArray("parts");

        StringBuilder result = new StringBuilder();

        for (int i = 0; i < partsArray.length(); i++) {
            JSONObject part = partsArray.getJSONObject(i);
            if (part.has("text")) {
                result.append(part.getString("text"));
            }
        }

        return result.toString().trim();
    }

    /**
     * ============================= CONVERSATION MEMORY
     * =============================
     */
    private void saveToMemory(String userId, String userMessage, String botReply) {

        conversationMemory.putIfAbsent(userId, new ArrayList<>());
        List<String> history = conversationMemory.get(userId);

        history.add("User: " + userMessage);
        history.add("Bot: " + botReply);

        // Giữ tối đa 10 lượt (20 messages)
        if (history.size() > 20) {
            history.subList(0, history.size() - 20).clear();
        }
    }

    private String buildConversationHistory(String userId) {

        List<String> history = conversationMemory.get(userId);

        if (history == null || history.isEmpty()) {
            return "";
        }

        return String.join("\n", history);
    }
}
