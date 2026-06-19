/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import com.sun.net.httpserver.HttpServer;
import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.List;
import model.OrderDetails;
import model.Users;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.CartService;
import constant.*;

/**
 *
 * @author admin
 */
@Controller
@RequestMapping("/cart")
public class CartController {

    @Autowired
    private CartService cartService;

    @GetMapping
    public String viewCart(HttpSession session, Model model) {
        Users users = (Users) session.getAttribute(SessionConstants.USER);

        if (users == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        List<OrderDetails> cartItems = cartService.getCartItem(users.getUserId());

        BigDecimal subTotal = cartItems.stream()
                .map(item -> item.getPrice().multiply(BigDecimal.valueOf(item.getQuantity())))
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        BigDecimal shippingFee
                = subTotal.compareTo(BigDecimal.ZERO) > 0
                ? BigDecimal.valueOf(30000) : BigDecimal.ZERO;

        BigDecimal total = subTotal.add(shippingFee);

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("subTotal", subTotal);
        model.addAttribute("shippingFee", shippingFee);
        model.addAttribute("total", total);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.CART);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.CART_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CART);

        return ViewPathConstants.USER_LAYOUT;
    }

    @PostMapping("/add")
    public String addToCart(
            HttpSession session,
            @RequestParam("productId") int productId,
            @RequestParam(value = "quantity", defaultValue = "1") int quantity,
            RedirectAttributes ra
    ) {
        Users users = (Users) session.getAttribute(SessionConstants.USER);
        if (users == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        try {
            cartService.addToCart(users, productId, quantity);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Đã thêm sản phẩm vào giỏ hàng!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
        } catch (IllegalArgumentException e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, e.getMessage());
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        } catch (Exception e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Có lỗi xảy ra!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        }

        return "redirect:" + UrlConstants.CART;
    }

    @PostMapping("/increase/{detailId}")
    public String increaseQuantity(
            HttpSession session,
            @PathVariable("detailId") int detailId,
            RedirectAttributes ra
    ) {
        Users users = (Users) session.getAttribute(SessionConstants.USER);
        if (users == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        try {
            cartService.increaseQuantity(detailId);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Tăng số lượng thành công!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);

        } catch (IllegalArgumentException e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, e.getMessage());
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        } catch (Exception e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Có lỗi xảy ra!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        }
        return "redirect:" + UrlConstants.CART;
    }

    @PostMapping("/decrease/{detailId}")
    public String decreaseQuantity(
            HttpSession session,
            @PathVariable("detailId") int detailId,
            RedirectAttributes ra
    ) {
        Users users = (Users) session.getAttribute(SessionConstants.USER);
        if (users == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }
        try {
            cartService.decreaseQuantity(detailId);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Giảm số lượng thành công!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);

        } catch (IllegalArgumentException e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, e.getMessage());
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        } catch (Exception e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Có lỗi xảy ra!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        }
        return "redirect:" + UrlConstants.CART;
    }

    @GetMapping("/remove/{detailId}")
    public String removeFromCart(
            @PathVariable("detailId") int detailId,
            HttpSession session,
            RedirectAttributes ra
    ) {

        Users users = (Users) session.getAttribute(SessionConstants.USER);

        if (users == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }
        try {
            cartService.removeFromCart(detailId);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Xóa thành công!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);

        } catch (IllegalArgumentException e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, e.getMessage());
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        } catch (Exception e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Có lỗi xảy ra!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        }
        return "redirect:" + UrlConstants.CART;
    }

    @GetMapping("clear")
    public String clearCart(HttpSession session,
            RedirectAttributes ra) {
        Users users = (Users) session.getAttribute(SessionConstants.USER);
        if (users == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }
        try {
            cartService.clearCart(users.getUserId());
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Xóa thành công!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
        } catch (IllegalArgumentException e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, e.getMessage());
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        } catch (Exception e) {
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Có lỗi xảy ra!");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
        }
        return "redirect:" + UrlConstants.CART;
    }
}
