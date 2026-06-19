/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import jakarta.servlet.http.HttpSession;
import model.Users;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;
import service.CartService;
import constant.*;
@ControllerAdvice
public class BaseController {
    
    @Autowired
    private CartService cartService;

    @ModelAttribute("cartCount")
    public int getCartCount(HttpSession session) {
        Users user = (Users) session.getAttribute(SessionConstants.USER);
        
        if (user != null) {
            try {
                return cartService.getCartItemCount(user.getUserId());
            } catch (Exception e) {
                System.err.println("Error getting cart count: " + e.getMessage());
                return 0;
            }
        }
        
        return 0;
    }
}