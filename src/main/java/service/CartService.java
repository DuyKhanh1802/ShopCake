/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import model.OrderDetails;
import model.Orders;
import model.Products;
import model.Users;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import validation.Validation;

/**
 *
 * @author admin
 */
@Service
public class CartService {

    @Autowired
    private ProductsService productSer;

    @Autowired
    private OrdersService orderSer;

    @Autowired
    private OrderDetailsService detailsSer;

    // 1. Lấy giỏ hàng hiện tại (status = 'Cart')
    public void addToCart(Users users, int productId, int quantity) {

        // 1. Tìm giỏ hàng
        Orders cart = orderSer.findCartByUser(users.getUserId());

        String productError = Validation.validateQuantityInRange(quantity, 1, 99);
        if (productError != null) {
            throw new IllegalArgumentException(productError);
        }
     
        // 2. Nếu chưa có giỏ hàng → Tạo mới
        if (cart == null) {
            cart = new Orders();
            cart.setUserId(users);
            cart.setOrderDate(new Date());
            cart.setStatus("Cart");
            cart.setTotalPrice(BigDecimal.ZERO);
            cart.setShippingAddress("");
            orderSer.create(cart);
        }
        // 3. Lấy thông tin sản phẩm
        Products products = productSer.findById(productId);
         if (products == null) {
            throw new IllegalArgumentException("Sản phẩm không tồn tại!");
        }
        
        // 3. Check sản phẩm còn bán không
        if (products.getStatus() == null || !products.getStatus()) {
            throw new IllegalArgumentException("Sản phẩm đã ngừng bán!");
        }
        
        // 4. Check stock
        if ( products.getStockQuantity() < quantity) {
            throw new IllegalArgumentException(
                "Không đủ hàng trong kho! (Còn " + 
                (products.getStockQuantity()) + 
                " sản phẩm)"
            );
        }

        
        // 4. Kiểm tra sản phẩm đã có trong giỏ chưa
        OrderDetails existingItem = detailsSer.findByOrderAndProduct(cart.getOrderId(), productId);

        if (existingItem != null) {
            // Tăng số lượng          
            existingItem.setQuantity(existingItem.getQuantity() + quantity);
            detailsSer.update(existingItem);

        } else {
            // Thêm mới

            OrderDetails newItem = new OrderDetails();
            newItem.setOrderId(cart);
            newItem.setProductId(products);
            newItem.setQuantity(quantity);
            newItem.setPrice(products.getPrice());
            detailsSer.create(newItem);

        }

        // 5. Cập nhật tổng tiền      
        updateCartTotal(cart.getOrderId());
    }

    private void updateCartTotal(int orderId) {
        BigDecimal total = detailsSer.calculateCartTotal(orderId);
        Orders cart = orderSer.findById(orderId);
        if (cart != null) {
            cart.setTotalPrice(total != null ? total : BigDecimal.ZERO);
            orderSer.update(cart);
        }
    }

    public void increaseQuantity(int orderDetailId) {
        OrderDetails detail = detailsSer.findById(orderDetailId);
        if (detail != null) {
            Products product = detail.getProductId();
            if(detail.getQuantity() + 1 > product.getStockQuantity()){
                throw new IllegalArgumentException("Không đủ hàng");
            }
            detail.setQuantity(detail.getQuantity() + 1);
            detailsSer.update(detail);
            updateCartTotal(detail.getOrderId().getOrderId());
        }
    }

    public void decreaseQuantity(int orderDetailId) {
        OrderDetails detail = detailsSer.findById(orderDetailId);        
        if (detail != null) {
            int newQuantity = detail.getQuantity() - 1;
            if (newQuantity <= 0) {
                detailsSer.delete(orderDetailId);
            } else {
                detail.setQuantity(newQuantity);
                detailsSer.update(detail);
            }
            updateCartTotal(detail.getOrderId().getOrderId());
        }
    }
    // cập nhật số lượng trực tiếp

    public void updateQuantity(int orderDetailId, int quantity) {
        OrderDetails detail = detailsSer.findById(orderDetailId);
        if (detail != null) {
            if (quantity <= 0) {
                detailsSer.delete(orderDetailId);
            } else {
                detail.setQuantity(quantity);
                detailsSer.update(detail);
            }
            updateCartTotal(detail.getOrderId().getOrderId());
        }
    }
    // xóa sp khỏi giỏ

    public void removeFromCart(int orderDetailId) {
        OrderDetails detail = detailsSer.findById(orderDetailId);
        if (detail != null) {
            int orderId = detail.getOrderId().getOrderId();
            detailsSer.delete(orderDetailId);
            updateCartTotal(orderId);
        }
    }
    // xóa toàn bộ sp

    public void clearCart(int userId) {
        Orders cart = orderSer.findCartByUser(userId);
        if (cart != null) {
            detailsSer.deleteByOrder(cart.getOrderId());
            cart.setTotalPrice(BigDecimal.ZERO);
            orderSer.update(cart);
        }
    }
    // lấy sp trg giỏ

    public List<OrderDetails> getCartItem(int userId) {
        Orders cart = orderSer.findCartByUser(userId);
        if (cart != null) {
            return detailsSer.findByOrder(cart.getOrderId());
        }
        return List.of();
    }
    // lấy tổng tiền

    public BigDecimal getCartTotal(int userId) {
        Orders cart = orderSer.findCartByUser(userId);
        if (cart != null) {
            return cart.getTotalPrice();
        }
        return BigDecimal.ZERO;
    }
    //Cart => order

    public void checkOut(int userId, String shippingAddress, String paymentMethod) {
        Orders cart = orderSer.findCartByUser(userId);
        if(cart == null && cart.getTotalPrice().compareTo(BigDecimal.ZERO) < 0){
            throw new IllegalArgumentException("Giỏ hàng trống");
        }
        
        List<OrderDetails> cartItem = detailsSer.findByOrder(cart.getOrderId());
        for (OrderDetails item : cartItem) {
            Products product = item.getProductId();
            int newStock = product.getStockQuantity() - item.getQuantity();
            
            if (newStock < 0) {
            throw new IllegalArgumentException(
                "Sản phẩm " + product.getProductName() + 
                " không đủ hàng! (Còn " + product.getStockQuantity() + ")"
            );
        }
            product.setStockQuantity(newStock);
            productSer.update(product);
        }
        
         
            cart.setOrderDate(new Date());
            cart.setShippingAddress(shippingAddress);
            cart.setPaymentMethod(paymentMethod);
            cart.setStatus("Pending");
            orderSer.update(cart);
        
    }

    public int getCartItemCount(int userId) {
        Orders cart = orderSer.findCartByUser(userId);
        if (cart != null) {
            Long count = detailsSer.sumQuantityByOrder(cart.getOrderId());
            return count != null ? count.intValue() : 0;
        }
        return 0;
    }

    public int getCartItemTypes(int userId) {
        Orders cart = orderSer.findCartByUser(userId);
        if (cart != null) {
            Long count = detailsSer.countItemsByOrder(cart.getOrderId());
            return count != null ? count.intValue() : 0;
        }
        return 0;
    }

    public Orders getCart(int userId) {
        return orderSer.findCartByUser(userId);
    }
}
