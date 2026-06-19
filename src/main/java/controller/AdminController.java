/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import constant.CssConstants;
import constant.PageTitleConstants;
import constant.ViewConstants;
import constant.ViewPathConstants;
import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import model.Orders;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import service.OrderDetailsService;
import service.OrdersService;
import service.ProductsService;
import service.UsersService;

/**
 *
 * @author admin
 */
@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private OrdersService ordersService;

    @Autowired
    private ProductsService productsService;

    @Autowired
    private UsersService usersService;

    @Autowired
    private OrderDetailsService orderDetailsService;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {

        LocalDate now = LocalDate.now();
        int currentMonth = now.getMonthValue();
        int currentYear = now.getYear();

        List<Orders> allOrders = ordersService.findAllOrderExceptXCart();

        BigDecimal currentRevenue = allOrders.stream()
                .filter(o -> isInMonth(o, currentMonth, currentYear))
                .filter(o -> !"Cancelled".equals(o.getStatus()))
                .map(Orders::getTotalPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        long currentOrders = allOrders.stream()
                .filter(o -> isInMonth(o, currentMonth, currentYear))
                .filter(o -> !"Cancelled".equals(o.getStatus()))
                .count();

        long totalCustomers = usersService.countUser();

        long totalProducts = productsService.countAllProducts();

        long productsInStock = productsService.countProductInStock();

        List<Orders> recentOrders = ordersService.findRecentOrder(5);

        List<Map<String, Object>> topProducts = getTopSellingProducts(5);

        model.addAttribute("totalRevenue", currentRevenue);
        model.addAttribute("totalOrders", currentOrders);
        model.addAttribute("totalCustomers", totalCustomers);
        model.addAttribute("totalProducts", totalProducts);
        model.addAttribute("productsInStock", productsInStock);
        model.addAttribute("recentOrders", recentOrders);
        model.addAttribute("topProducts", topProducts);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.DASHBOARD);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.DASHBOARD_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.DASHBOARD);

        return ViewPathConstants.ADMIN_LAYOUT;
    }

    private boolean isInMonth(Orders order, int month, int year) {
        if (order.getOrderDate() == null) {
            return false;
        }
        LocalDate orderDate = order.getOrderDate().toInstant()
                .atZone(ZoneId.systemDefault()).toLocalDate();
        return orderDate.getMonthValue() == month && orderDate.getYear() == year;
    }

    private List<Map<String, Object>> getTopSellingProducts(int limit) {
        List<Object[]> results = orderDetailsService.getTopSellingProducts(limit);

        return results.stream()
                .map(row -> {
                    Map<String, Object> map = new HashMap<>();
                    map.put("productName", row[1]);
                    map.put("soldCount", row[2]);
                    map.put("revenue", row[3]);
                    return map;
                })
                .collect(Collectors.toList());
    }
    
    @GetMapping("/revenue")
    public String report(Model model) {
        
        // KHÔNG CẦN LOGIC GÌ CẢ - JSP ĐÃ HARD CODE HẾT DATA
        
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.REVENUE);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.REVENUE_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.REVENUE);
        
        return ViewPathConstants.ADMIN_LAYOUT;
    }
}
