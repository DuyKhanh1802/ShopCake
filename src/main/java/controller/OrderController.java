/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import jakarta.servlet.http.HttpSession;
import java.util.List;
import model.OrderDetails;
import model.Orders;
import model.Users;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.OrderDetailsService;
import service.OrdersService;
import constant.*;
import jakarta.enterprise.inject.spi.Producer;
import model.Products;
import service.ProductsService;
/**
 *
 * @author admin
 */
@Controller
@RequestMapping("/order")
public class OrderController {

    @Autowired
    private OrderDetailsService orderDetailsService;
    
    @Autowired
    private ProductsService productService;

    @Autowired
    private OrdersService ordersService;

    @GetMapping("/history")
    public String orderHistory(
            HttpSession session,
            Model model) {
        Users user = (Users) session.getAttribute(SessionConstants.USER);
        if (user == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        List<Orders> orders = ordersService.finOrderByUser(user.getUserId());

        model.addAttribute("orders", orders);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.CART_HISTORY);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.CART_HISTORY_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ORDER);
        return ViewPathConstants.USER_LAYOUT;
    }

    @GetMapping("/success/{orderId}")
    public String orderSuccess(HttpSession session,
            Model model,
            @PathVariable("orderId") int orderId
    ) {
        Users user = (Users) session.getAttribute(SessionConstants.USER);
        if (user == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        Orders order = ordersService.findById(orderId);
        if (order == null || !order.getUserId().getUserId().equals(user.getUserId())) {
            return "redirect:" + UrlConstants.ORDER_HISTORY;
        }

        List<OrderDetails> orderDetails = orderDetailsService.findByOrder(orderId);

        model.addAttribute("order", order);
        model.addAttribute("orderDetails", orderDetails);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.CART_SUCCESS);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.CART_SUCCESS_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ORDER);
        return ViewPathConstants.USER_LAYOUT;
    }

    @GetMapping("/detail/{orderId}")
    public String orderDetails(@PathVariable("orderId") int orderId,
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes
    ) {
        Users user = (Users) session.getAttribute(SessionConstants.USER);
        if (user == null) {
           return "redirect:" + UrlConstants.LOGIN;
        }
        Orders order = null;
        try {
            order = ordersService.findById(orderId);
            if (order == null || !order.getUserId().getUserId().equals(user.getUserId())) {
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, "Bạn ko có quyền xem đơn hàng này");
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
                return "redirect:" + UrlConstants.ORDER_HISTORY;
            }
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, e.getMessage());
            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            return "redirect:" + UrlConstants.ORDER_HISTORY;
        }

        List<OrderDetails> orderDetails = orderDetailsService.findByOrder(orderId);
        model.addAttribute("order", order);
        model.addAttribute("orderDetails", orderDetails);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ORDERDETAIL + orderId);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ORDERDETAIL_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ORDER);

        return ViewPathConstants.USER_LAYOUT;
    }

    @PostMapping("/cancel/{orderId}")
    public String cancelOrder(
            HttpSession session,
            RedirectAttributes redirectAttributes,
            @PathVariable("orderId") int orderId
    ) {
        Users user = (Users) session.getAttribute(SessionConstants.USER);
        if (user == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        try {
            Orders order = ordersService.findById(orderId);

            if (order == null || !order.getUserId().getUserId().equals(user.getUserId())) {
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, "Bạn ko có quyền hủy đơn hàng này");
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
                return "redirect:" + UrlConstants.ORDER_HISTORY;
            }

            if (!"Pending".equals(order.getStatus())) {
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, "Ko thể hủy đơn hàng");
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
                return "redirect:" + UrlConstants.ORDER_DETAIL + orderId;
            }
            List<OrderDetails> orderDetail = orderDetailsService.findByOrder(orderId);
            for (OrderDetails item : orderDetail) {
                Products product = item.getProductId();
                product.setStockQuantity(product.getStockQuantity() + item.getQuantity());
                productService.update(product);
            }
            
            order.setStatus("Cancelled");
            ordersService.update(order);

            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, "Xóa sản đơn hàng thành công");
            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, e.getMessage());
            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        }

        return "redirect:" + UrlConstants.ORDER_HISTORY;
    }
}
