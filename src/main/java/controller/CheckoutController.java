package controller;

import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.List;
import model.OrderDetails;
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
import service.CartService;
import constant.*;

@Controller
@RequestMapping("/checkout")
public class CheckoutController {

    @Autowired
    private CartService cartService;

    @GetMapping
    public String showCheckout(HttpSession session, Model model) {
        Users user = (Users) session.getAttribute(SessionConstants.USER);
        if (user == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        List<OrderDetails> cartItems = cartService.getCartItem(user.getUserId());
        if (cartItems.isEmpty()) {
            return "redirect:" + UrlConstants.CART;
        }

        // Calculate subtotal
        BigDecimal subTotal = cartItems.stream()
                .map(item -> item.getPrice().multiply(BigDecimal.valueOf(item.getQuantity())))
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        // ✅ FIX: Shipping fee logic
        BigDecimal shippingFee = subTotal.compareTo(BigDecimal.valueOf(200000)) >= 0
                ? BigDecimal.ZERO 
                : BigDecimal.valueOf(30000);

        BigDecimal total = subTotal.add(shippingFee);

        model.addAttribute("user", user);
        model.addAttribute("cartItems", cartItems);
        model.addAttribute("subTotal", subTotal);
        model.addAttribute("shippingFee", shippingFee);
        model.addAttribute("total", total);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.CHECKOUT);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.CHECKOUT_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CHECKOUT);

        return ViewPathConstants.USER_LAYOUT;
    }

    @PostMapping
    public String processCheckout(
            HttpSession session,
            RedirectAttributes ra,
            @RequestParam("fullName") String fullName,
            @RequestParam("address") String address,
            @RequestParam("phone") String phone,
            @RequestParam("city") String city,
            @RequestParam(value = "note", required = false) String note,
            @RequestParam("paymentMethod") String paymentMethod
    ) {
        Users user = (Users) session.getAttribute(SessionConstants.USER);
        if (user == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        try {
           // Tạo địa chỉ đầy đủ
            String fullAddress = address + ", " + city;
            if (note != null && !note.trim().isEmpty()) {
                fullAddress += " (Ghi chú: " + note + ")";
            }
            
            // Lấy orderId trước khi checkout (cart → order)
            Orders cart = cartService.getCart(user.getUserId());
            int orderId = cart.getOrderId();
            
            // Checkout (chuyển Cart → Pending)
            cartService.checkOut(user.getUserId(), fullAddress, paymentMethod);
                
                if ("Banking".equals(paymentMethod)) {
                    return "redirect:/payment/qr?orderId=" + orderId;
                } else {
                    // COD
                    return "redirect:" + UrlConstants.ORDER_SUCCESS + orderId;
                }
            
        } catch (IllegalArgumentException e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Có lỗi xảy ra: " + e.getMessage());
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            return "redirect:" + UrlConstants.CHECKOUT;
        }
    }
}
