/*
     * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
     * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import constant.*;
import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;
import model.Products;
import model.Users;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.ProductsService;
import service.RecomendationService;

@Controller
@RequestMapping("/page")
public class PageController {

    @GetMapping("/")
    public String root() {
        return "redirect:/home";
    }
    @Autowired
    private RecomendationService recommendationService;

    @GetMapping("/home")
    public String home(Model model, HttpSession session) {

        Users user = (Users) session.getAttribute(SessionConstants.USER);

        List<Products> products = productsService.findAll();

        List<Products> recommendations = new ArrayList<>();

        if (user != null) {
            // Nếu user đã login → Gợi ý dựa trên lịch sử
            recommendations = recommendationService.getRecommendations(user.getUserId(), 4);
        } else {
            // Nếu chưa login → Hiển thị sản phẩm phổ biến
            recommendations = products.stream().limit(6).collect(Collectors.toList());
        }
        model.addAttribute("products", products);
        model.addAttribute("recommendations", recommendations);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.HOME);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.HOME_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.HOME);
        return ViewPathConstants.USER_LAYOUT;
    }

    @GetMapping("/about")
    public String about(Model model) {
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ABOUT);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ABOUT_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ABOUT);
        return ViewPathConstants.USER_LAYOUT;
    }

    @Autowired
    private ProductsService productsService;

    @GetMapping("/product")
    public String list(Model model,
            @RequestParam(value = "categories", required = false) String categories,
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "priceRange", required = false) String priceRange,
            @RequestParam(value = "sort", required = false) String sort) {
        List<Products> products;
        if (categories != null && !categories.isEmpty()) {
            products = productsService.findByCategories(categories);
        } else if (keyword != null && !keyword.isEmpty()) {
            products = productsService.findByName(keyword);
        } else {
            products = productsService.findAll();
        }

        if (priceRange != null && !priceRange.isEmpty()) {
            products = filterByPrice(products, priceRange);
        }

        if (sort != null && !sort.isEmpty()) {
            products = sortProducts(products, sort);
        }
        model.addAttribute("products", products);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.PRODUCT);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.PRODUCT_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.PRODUCT);
        return ViewPathConstants.USER_LAYOUT;
    }

    private List<Products> sortProducts(List<Products> products, String sort) {
        switch (sort) {
            case "price-asc":

                return products.stream()
                        .sorted(Comparator.comparing(Products::getPrice))
                        .collect(Collectors.toList());

            case "price-desc":
                return products.stream()
                        .sorted(Comparator.comparing(Products::getPrice).reversed())
                        .collect(Collectors.toList());
            case "name":
                return products.stream()
                        .sorted(Comparator.comparing(Products::getProductName))
                        .collect(Collectors.toList());
            default:
                return products;
        }
    }

    private List<Products> filterByPrice(List<Products> products, String priceRange) {

        if (priceRange == null || priceRange.isEmpty() || !priceRange.contains("-")) {
            return products;
        }
        try {
            String[] range = priceRange.split("-");
            if (range.length != 2) {
                return products;
            }
            BigDecimal minprice = new BigDecimal(range[0]);
            BigDecimal maxprice = new BigDecimal(range[1]);

            return products.stream()
                    .filter(p -> p.getPrice().compareTo(minprice) >= 0 && p.getPrice().compareTo(maxprice) <= 0)
                    .collect(Collectors.toList());
        } catch (NumberFormatException e) {
            return products;
        }
    }

    @GetMapping("/blog")
    public String blogList(Model model) {
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.BLOG);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.BLOG_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.BLOG);
        return ViewPathConstants.USER_LAYOUT;
    }

    @GetMapping("/blog/{postId}")
    public String blogDetail(@PathVariable("postId") String postId, Model model) {

        // Map postId → JSP file
        String jspFile;
        String pageTitle;

        switch (postId) {
            case "banh-chocolate":
                jspFile = ViewPathConstants.CHOCOLATE_PAGE;
                pageTitle = PageTitleConstants.CHOCOLATE;
                break;

            case "macarons":
                jspFile = ViewPathConstants.MACARONS_PAGE;
                pageTitle = PageTitleConstants.MACARONS;
                break;

            case "dung-cu":
                jspFile = ViewPathConstants.TOOLS_PAGE;
                pageTitle = PageTitleConstants.TOOL;
                break;

            case "chon-bot":
                jspFile = ViewPathConstants.FLOOR_PAGE;
                pageTitle = PageTitleConstants.FLOUR;
                break;

            case "trang-tri-banh":
                jspFile = ViewPathConstants.DECORATE_PAGE;
                pageTitle = PageTitleConstants.DECORATE;
                break;

            case "hanh-trinh":
                jspFile = ViewPathConstants.TRIP_PAGE;
                pageTitle = PageTitleConstants.TRIP;
                break;
            default:
                // Nếu không tìm thấy → về trang blog
                return "redirect:" + UrlConstants.BLOG;
        }

        model.addAttribute(ViewConstants.PAGE_TITLE, pageTitle);
        model.addAttribute(ViewConstants.BODY, jspFile);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.BLOG);

        return ViewPathConstants.USER_LAYOUT;
    }

    @GetMapping("/contact")
    public String showContact(Model model) {

        // Chỉ set view attributes, không cần xử lý form
        model.addAttribute(ViewConstants.PAGE_TITLE, "Liên hệ - Sweet Bakery");
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.CONTACT_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CONTACT);

        return ViewPathConstants.USER_LAYOUT;
    }

}
