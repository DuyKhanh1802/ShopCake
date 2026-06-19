/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import java.util.List;
import model.OrderDetails;
import model.Orders;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import repository.OrdersRepository;

/**
 *
 * @author admin
 */
@Service
public class OrdersService {
    @Autowired
    private  OrdersRepository order;
    
    public void create(Orders orders){    
        order.create(orders);
    }
    
    public void update(Orders orders){
        
        order.update(orders);
    }
    
    public void delete(int id){
        Orders orders = order.findById(id);
        if (orders == null) {
            throw new IllegalArgumentException("Không tìm thấy đơn hàng!");
        }
        
        order.delete(id);
    }
    
    public Orders findCartByUser(int userId){
        return order.findCartByUser(userId);
    }
    
    public Orders findById(int id){
        return order.findById(id);
    }
    
    public List<Orders> finOrderByUser(int userId){
        return order.findOrderByUser(userId);               
    }
    
     public List<Orders> findAll() {
        return order.findAll();
    }
 
    public List<Orders> findByStatus(String status) {
        return order.findByStatus(status);
    }

    // Thống kê
    public Long countAll() {
        return order.countAll();
    }
    
    public Long countByUser(int userId) {
        return order.countByUser(userId);
    }
    
    public Double calculateTotalRevenue() {
        return order.calculateTotalRevenue();
    }
    
    // Cập nhật status đơn hàng
    public void updateStatus(int orderId, String newStatus) {
        Orders orders = order.findById(orderId);
        if (orders != null) {
            orders.setStatus(newStatus);
            order.update(orders);
        }
    }
    
    public List<Orders> findAllOrderExceptXCart(){
        return order.findAllOrderExceptXCart();
    }
    
    public  List<Orders> findRecentOrder(int limit){
        return order.finfRecentOrder(limit);
    }
}

