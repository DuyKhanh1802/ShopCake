package controller;

import jakarta.servlet.http.HttpSession;
import model.Orders;
import model.Users;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.OrdersService;
import constant.*;

@Controller
@RequestMapping("/payment")
public class PaymentController {
    
    @Autowired
    private OrdersService ordersService;
    
    @GetMapping("/qr")
    public String showQR(
            @RequestParam("orderId") int orderId,
            HttpSession session,
            Model model,
            RedirectAttributes ra
    ) {
        Users user = (Users) session.getAttribute(SessionConstants.USER);
        if (user == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }
        
        Orders order = ordersService.findById(orderId);
        
        // Check quyền xem đơn
        if (order == null || !order.getUserId().getUserId().equals(user.getUserId())) {
            ra.addFlashAttribute("message", "Không tìm thấy đơn hàng!");
            ra.addFlashAttribute("messageType", "error");
            return "redirect:" + UrlConstants.ORDER_HISTORY;
        }
        
        // Tạo QR code URL
        String qrContent = generateQRContent(order);
        
        model.addAttribute("order", order);
        model.addAttribute("qrContent", qrContent);
        model.addAttribute(ViewConstants.PAGE_TITLE, "Thanh toán");
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.PAYMENT_QR_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.PAYMENT);
        
        return ViewPathConstants.USER_LAYOUT;
    }
    
    @PostMapping("/confirm")
    public String confirmPayment(
            @RequestParam("orderId") int orderId,
            HttpSession session,
            RedirectAttributes ra
    ) {
        Users user = (Users) session.getAttribute(SessionConstants.USER);
        if (user == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }
        
        Orders order = ordersService.findById(orderId);
        if (order == null || !order.getUserId().getUserId().equals(user.getUserId())) {
            ra.addFlashAttribute("message", "Không tìm thấy đơn hàng!");
            ra.addFlashAttribute("messageType", "error");
            return "redirect:" + UrlConstants.ORDER_HISTORY;
        }
        
        ra.addFlashAttribute("message", "Đơn hàng đã được tạo! Vui lòng chờ xác nhận.");
        ra.addFlashAttribute("messageType", "success");
        
        return "redirect:" + UrlConstants.ORDER_SUCCESS + orderId;
    }
    
    /**
     * Tạo URL QR Code theo chuẩn VietQR
     */
    private String generateQRContent(Orders order) {
        String bankCode = "BIDV";  // VCB
        String accountNo = "8830016176";  // Số TK của bạn
        String accountName = "PHAM DUY KHANH";  // Tên TK
        
        // Chuyển BigDecimal sang String, bỏ dấu chấm thập phân
        String amount = order.getTotalPrice().toString().replace(".", "");
        
        // Nội dung chuyển khoản
        String description = "DH" + order.getOrderId();
        
        // URL VietQR
        return String.format(
            "https://res.cloudinary.com/dhwtycrov/image/upload/v1773165813/xfktoznli6qmlzxpfzmm.jpg",
            bankCode, accountNo, amount, description, accountName
        );
    }
}