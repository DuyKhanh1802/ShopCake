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
import org.eclipse.tags.shaded.org.apache.xpath.operations.Mod;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.OrderDetailsService;
import service.OrdersService;
import constant.*;

@Controller
@RequestMapping("/admin/orders")
public class AdminOrderController {

    @Autowired
    private OrdersService ordersService;
    
    
    @Autowired
    private OrderDetailsService orderDetailService;
    @GetMapping()
    public String orderList(Model model,
            HttpSession session,
            @RequestParam(value = "status", required = false) String status,
            @RequestParam(value = "search", required = false) String search
    ) {
        

        List<Orders> orders = ordersService.findAllOrderExceptXCart();
        if (status != null && !status.trim().isEmpty() && !status.equals("all")) {
            orders = orders.stream()
                    .filter(o -> o.getStatus().equalsIgnoreCase(status))
                    .toList();
        }

        if (search != null && !search.isEmpty()) {
            String searchLower = search.toLowerCase();
            orders = orders.stream()
                    .filter(o -> String.valueOf(o.getOrderId()).contains(searchLower)
                    ||(o.getUserId().getFullName() != null && o.getUserId().getFullName().toLowerCase().contains(searchLower))
                    || ( o.getUserId().getPhone() != null && o.getUserId().getPhone().contains(searchLower) )
                    ).toList();
        }

        long totalOrders = orders.size();
        long pendingOrders = orders.stream().filter(o -> "Pending".equalsIgnoreCase(o.getStatus())).count();
        long processingOrders = orders.stream().filter(o -> "Processing".equalsIgnoreCase(o.getStatus())).count();
        long completedOrders = orders.stream().filter(o -> "Completed".equalsIgnoreCase(o.getStatus())).count();
        long deliveredOrders = orders.stream().filter(o -> "Delivered".equalsIgnoreCase(o.getStatus())).count();
        long cancelleddOrders = orders.stream().filter(o -> "Cancelled".equalsIgnoreCase(o.getStatus())).count();

        model.addAttribute("orders", orders);
        model.addAttribute("totalOrders", totalOrders);
        model.addAttribute("pendingOrders", pendingOrders);
        model.addAttribute("processingOrders", processingOrders);
        model.addAttribute("deliveredOrders", deliveredOrders);
        model.addAttribute("completedOrders", completedOrders);
        model.addAttribute("cancelledOrders", cancelleddOrders);
        model.addAttribute("selectedStatus", status);
        model.addAttribute("searchKeyword", search);

        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ORDER1);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ORDER1_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ORDER1);

        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @PostMapping("/updateStatus/{orderId}")
    public String newStatus(Model model,
            @PathVariable("orderId") int orderId,
            @RequestParam(value = "newStatus", required = false) String newStatus,
            RedirectAttributes redirectAttributes
    ) {
        try {
            Orders orders = ordersService.findById(orderId);
            if (orders != null) {
                orders.setStatus(newStatus);
                ordersService.update(orders);
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, "Cập nhật trạng thái thành công");
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
            } else {
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, "Không tìm thấy đơn hàng");
                redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, "Có lỗi xảy ra" + e.getMessage());
            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        }

        return "redirect:" + UrlConstants.ADMIN_ORDERS;

    }
   
     @GetMapping("/detail/{orderId}")
    public String orderDetail(
            @PathVariable("orderId") int orderId,
            Model model,
            RedirectAttributes redirectAttributes
    ) {
        // 1. Tìm đơn hàng
        Orders order = ordersService.findById(orderId);

        if (order == null) {
            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE, "Không tìm thấy đơn hàng!");
            redirectAttributes.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            return "redirect:" + UrlConstants.ADMIN_ORDERS;
        }

        // 2. Lấy danh sách sản phẩm trong đơn
        List<OrderDetails> orderDetails = orderDetailService.findByOrder(orderId);

        model.addAttribute("order", order);
        model.addAttribute("orderDetails", orderDetails);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ORDERDETAIL + orderId);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ORDERDETAIL_PAGEA);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ORDERDETAIL);

        return ViewPathConstants.ADMIN_LAYOUT;
    }


}
