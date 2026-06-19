/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import model.Orders;
import model.OrderDetails;
import model.Products;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class RecomendationService {
    
    @Autowired
    private OrderDetailsService orderDetailsService;
    
    @Autowired
    private OrdersService ordersService;
    
    @Autowired
    private ProductsService productsService;
    

    public List<Products> getRecommendations(int userId, int limit) {
        System.out.println("=== COLLABORATIVE FILTERING START ===");
        System.out.println("User ID: " + userId);
        
        // BƯỚC 1: Lấy tất cả sản phẩm user đã mua
        Set<Integer> userProducts = getUserPurchasedProducts(userId);
        System.out.println("User purchased products: " + userProducts.size());
        
        // Nếu user chưa mua gì → Trả về sản phẩm phổ biến
        if (userProducts.isEmpty()) {
            System.out.println("User has no purchase history → Return popular products");
            return getPopularProducts(limit);
        }
        
        // BƯỚC 2: Tìm users tương tự
        List<SimilarUser> similarUsers = findSimilarUsers(userId, userProducts);
        System.out.println("Found similar users: " + similarUsers.size());
        
        if (similarUsers.isEmpty()) {
            System.out.println("No similar users found → Return popular products");
            return getPopularProducts(limit);
        }
        
        // BƯỚC 3: Tính điểm cho mỗi sản phẩm
        Map<Integer, Integer> productScores = new HashMap<>();
        
        for (SimilarUser similar : similarUsers) {
            Set<Integer> theirProducts = getUserPurchasedProducts(similar.userId);
            
            System.out.println("Similar User " + similar.userId + 
                             " (score: " + similar.score + ") has " + theirProducts.size() + " products");
            
            for (Integer productId : theirProducts) {
                // Chỉ tính điểm cho sản phẩm user CHƯA mua
                if (!userProducts.contains(productId)) {
                    productScores.put(productId, 
                        productScores.getOrDefault(productId, 0) + similar.score);
                }
            }
        }
        
        System.out.println("Candidate products: " + productScores.size());
        
        // BƯỚC 4: Sort theo score và trả về top N
        List<Products> recommendations = productScores.entrySet().stream()
            .sorted(Map.Entry.<Integer, Integer>comparingByValue().reversed())
            .limit(limit)
            .map(entry -> {
                Products p = productsService.findById(entry.getKey());
                System.out.println("  → " + (p != null ? p.getProductName() : "null") + 
                                 " (score: " + entry.getValue() + ")");
                return p;
            })
            .filter(Objects::nonNull)
            .collect(Collectors.toList());
        
        System.out.println("=== COLLABORATIVE FILTERING END ===");
        System.out.println("Recommendations: " + recommendations.size());
        
        return recommendations;
    }

    private Set<Integer> getUserPurchasedProducts(int userId) {
        List<Orders> orders = ordersService.finOrderByUser(userId);
        Set<Integer> products = new HashSet<>();
        
        for (Orders order : orders) {
            // Chỉ tính đơn đã hoàn thành
            if ("Completed".equals(order.getStatus()) || "Delivered".equals(order.getStatus())) {
                List<OrderDetails> details = orderDetailsService.findByOrder(order.getOrderId());
                for (OrderDetails detail : details) {
                    products.add(detail.getProductId().getProductId());
                }
            }
        }
        
        return products;
    }

    private List<SimilarUser> findSimilarUsers(int userId, Set<Integer> userProducts) {
        // Lấy tất cả users và sản phẩm họ đã mua
        Map<Integer, Set<Integer>> allUserProducts = new HashMap<>();
        
        List<Orders> allOrders = ordersService.findAll();
        
        for (Orders order : allOrders) {
            int otherUserId = order.getUserId().getUserId();
            
            // Skip chính user hiện tại
            if (otherUserId == userId) continue;
            
            // Chỉ tính đơn completed
            if (!"Completed".equals(order.getStatus()) && 
                !"Delivered".equals(order.getStatus())) {
                continue;
            }
            
            allUserProducts.putIfAbsent(otherUserId, new HashSet<>());
            
            List<OrderDetails> details = orderDetailsService.findByOrder(order.getOrderId());
            for (OrderDetails detail : details) {
                allUserProducts.get(otherUserId).add(detail.getProductId().getProductId());
            }
        }
        
        // Tính similarity với từng user
        List<SimilarUser> similarUsers = new ArrayList<>();
        
        for (Map.Entry<Integer, Set<Integer>> entry : allUserProducts.entrySet()) {
            int otherUserId = entry.getKey();
            Set<Integer> otherProducts = entry.getValue();
            
            // Tính số sản phẩm chung (intersection)
            Set<Integer> intersection = new HashSet<>(userProducts);
            intersection.retainAll(otherProducts);
            
            // Nếu có sản phẩm chung → Tính similarity
            if (!intersection.isEmpty()) {
                // Jaccard Similarity (cải tiến)
                double similarity = (double) intersection.size() / 
                    Math.sqrt((double) userProducts.size() * otherProducts.size());
                
                // Convert sang điểm (0-100)
                int score = (int) (similarity * 100);
                
                if (score > 0) {
                    similarUsers.add(new SimilarUser(otherUserId, score));
                }
            }
        }
        
        // Sort theo similarity giảm dần, lấy top 10
        return similarUsers.stream()
            .sorted((a, b) -> b.score - a.score)
            .limit(10)
            .collect(Collectors.toList());
    }
    
    /**
     * Fallback: Trả về sản phẩm phổ biến nhất (có nhiều người mua)
     */
    private List<Products> getPopularProducts(int limit) {
        // Đếm số lần mỗi sản phẩm được mua
        Map<Integer, Integer> productCounts = new HashMap<>();
        
        List<Orders> allOrders = ordersService.findAll();
        
        for (Orders order : allOrders) {
            if ("Completed".equals(order.getStatus()) || "Delivered".equals(order.getStatus())) {
                List<OrderDetails> details = orderDetailsService.findByOrder(order.getOrderId());
                for (OrderDetails detail : details) {
                    int productId = detail.getProductId().getProductId();
                    productCounts.put(productId, productCounts.getOrDefault(productId, 0) + 1);
                }
            }
        }
        
        
        
        // Sort theo số lần mua
        return productCounts.entrySet().stream()
            .sorted(Map.Entry.<Integer, Integer>comparingByValue().reversed())
            .limit(limit)
            .map(entry -> productsService.findById(entry.getKey()))
            .filter(Objects::nonNull)
            .collect(Collectors.toList());
    }

    static class SimilarUser {
        int userId;
        int score;  
        
        SimilarUser(int userId, int score) {
            this.userId = userId;
            this.score = score;
        }
        
        @Override
        public String toString() {
            return "User " + userId + " (score: " + score + ")";
        }
    }
}