/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import java.math.BigDecimal;
import java.util.List;
import model.OrderDetails;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import repository.OrderDetailsRepository;

/**
 *
 * @author admin
 */
@Service
public class OrderDetailsService {
    
    @Autowired
    private OrderDetailsRepository orderDetail;
    
    public void create(OrderDetails orderDetails){
        orderDetail.create(orderDetails);
    }
    
    public void update(OrderDetails orderDetails){       
        orderDetail.update(orderDetails);
    }
    
    public void delete(int id){
        OrderDetails orderDetails = orderDetail.findById(id);
        if (orderDetails == null) {
            throw new IllegalArgumentException("Không tìm thấy order detail!");
        }       
        orderDetail.delete(id);
    }
    
    public OrderDetails findById(int id){
        return orderDetail.findById(id);
    }
    public OrderDetails findByOrderAndProduct(int orderId, int productId){
        return orderDetail.findByOrderAndProduct(orderId, productId);
    }
    
    public List<OrderDetails> findByOrder(int orderId){
        return orderDetail.findByOrder(orderId);
    }
    
    public List<OrderDetails> findByProduct(int productId) {
        return orderDetail.findByProduct(productId);
    }
    
    // Tính toán
    public BigDecimal calculateCartTotal(int orderId) {
        return orderDetail.caculateCartTotal(orderId);
    }
    
    public Long countItemsByOrder(int orderId) {
        return orderDetail.countItemsByOrder(orderId);
    }
    
    public Long sumQuantityByOrder(int orderId) {
        return orderDetail.sumQuantityByOrder(orderId);
    }
    
    // Xóa hàng loạt
    public void deleteByOrder(int orderId) {
        orderDetail.deleteByOrder(orderId);
    }
    
    // Thống kê
    public List<Object[]> getTopSellingProducts(int limit) {
        return orderDetail.getTopSellingProducts(limit);
    }
    
    public Double calculateRevenueByProduct(int productId) {
        return orderDetail.calculateRevenueByProduct(productId);
    }
    
     
}
