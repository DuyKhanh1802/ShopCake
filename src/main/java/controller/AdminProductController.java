/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import java.util.List;
import model.Categories;
import model.Products;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import service.CategoriesService;
import service.ProductsService;
import constant.*;
import jakarta.validation.Valid;
import java.math.BigDecimal;
import org.springframework.validation.BindingResult;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin")
public class AdminProductController {

    @Autowired
    private ProductsService productsService;

    @Autowired
    private CategoriesService categoryService;

    @ModelAttribute("categories")
    public List<?> loadCategories() {
        return categoryService.findAll();
    }

    @GetMapping("/productAd")
    public String list(Model model,
            @RequestParam(value = "search", required = false) String search,
            @RequestParam(value = "price") int price
    ) {

        List<Products> products = productsService.findAll();
        if (search != null && !search.isEmpty()) {
            String searchLower = search.toLowerCase();
            products = products.stream()
                    .filter(o -> (o.getProductName() != null && o.getProductName().toLowerCase().contains(searchLower))
                    || (o.getCategoryId().getCategoryName() != null && o.getCategoryId().getCategoryName().contains(searchLower))
                    ).toList();
        }
        if (price > 0) {
            products = products.stream()
                    .filter(o -> (o.getPrice().equals(price))
                    ).toList();
        }
        model.addAttribute("searchKeyword", search);
        model.addAttribute("price",price);
        model.addAttribute("products", products);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.PRODUCT_ADMIN);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.PRODUCT_ADMIN_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.PRODUCT_ADMIN);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @GetMapping("/productAd/add")
    public String addProduct(Model model) {
        model.addAttribute("product", new Products());
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_PRODUCT);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_PRODUCT_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.PRODUCT_MODAL);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @PostMapping("/productAd/add")
    public String saveProduct(@Valid @ModelAttribute Products products,
            BindingResult result,
            RedirectAttributes ra,
            Model model) {
        if (result.hasErrors()) {
            String error = result.getAllErrors().get(0).getDefaultMessage();
            model.addAttribute(MessageConstants.MESSAGE, error);
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("products", products);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_PRODUCT);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_PRODUCT_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.PRODUCT_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;

        }
        try {
            Integer catId = products.getCategoryId().getCategoryId();
            Categories cat = categoryService.findById(catId);

            products.setCategoryId(cat);
            products.setStatus(true);

            productsService.create(products);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Thêm thành công");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
            return "redirect:" + UrlConstants.ADMIN_PRODUCT;
        } catch (IllegalArgumentException e) {
            model.addAttribute(MessageConstants.MESSAGE, e.getMessage());
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("products", products);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_PRODUCT);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_PRODUCT_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.PRODUCT_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;
        }
    }

    @GetMapping("/productAd/edit/{id}")
    public String editProduct(@PathVariable("id") int id, Model model) {
        model.addAttribute("products", productsService.findById(id));
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_PRODUCT);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_PRODUCT_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.PRODUCT_MODAL);

        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @PostMapping("/productAd/edit")
    public String updateProduct(@Valid @ModelAttribute Products products,
            BindingResult result,
            Model model,
            RedirectAttributes ra) {
        if (result.hasErrors()) {
            String error = result.getAllErrors().get(0).getDefaultMessage();
            model.addAttribute(MessageConstants.MESSAGE, error);
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("products", products);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_PRODUCT);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_PRODUCT_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.PRODUCT_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;

        }

        try {
            Integer catId = products.getCategoryId().getCategoryId();
            Categories cat = categoryService.findById(catId);

            products.setCategoryId(cat);
            products.setStatus(true);
            productsService.update(products);

            ra.addFlashAttribute(MessageConstants.MESSAGE, "Thêm thành công");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);

            return "redirect:" + UrlConstants.ADMIN_PRODUCT;
        } catch (IllegalArgumentException e) {
            model.addAttribute(MessageConstants.MESSAGE, e.getMessage());
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("products", products);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_PRODUCT);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_PRODUCT_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.PRODUCT_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;
        }
    }

    @GetMapping("/productAd/delete/{id}")
    public String deleteProduct(@PathVariable("id") int id,
            RedirectAttributes ra) {
        ra.addFlashAttribute(MessageConstants.MESSAGE, "Xóa thành công");
        ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
        productsService.delete(id);
        return "redirect:" + UrlConstants.ADMIN_PRODUCT;
    }

    /////////////////////////////
    @GetMapping("/categories")
    public String about(Model model) {

        List<Categories> categories = categoryService.findAll();
        model.addAttribute("categories", categories);
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.CATEGORIES);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.CATEGORIES_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CATEGORIES);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @GetMapping("/categories/add")
    public String addCategory(Model model) {
        model.addAttribute("category", new Categories());
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_CATEGORIES);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_CATEGORIES_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CATEGORIES_MODAL);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @PostMapping("/categories/add")
    public String saveCategory(@Valid @ModelAttribute Categories categories,
            BindingResult result,
            RedirectAttributes ra,
            Model model) {
        if (result.hasErrors()) {
            String error = result.getAllErrors().get(0).getDefaultMessage();

            model.addAttribute(MessageConstants.MESSAGE, error);
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("category", categories);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_CATEGORIES);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_CATEGORIES_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CATEGORIES_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;
        }
        try {
            categoryService.create(categories);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Thêm thành công");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
            return "redirect:" + UrlConstants.CATEGORIES_ADMIN;
        } catch (IllegalArgumentException e) {
            model.addAttribute(MessageConstants.MESSAGE, e.getMessage());
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("category", categories);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_CATEGORIES);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_CATEGORIES_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CATEGORIES_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;
        }

    }

    @GetMapping("/categories/edit/{id}")
    public String editCategory(@PathVariable("id") int id, Model model) {
        model.addAttribute("category", categoryService.findById(id));
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_CATEGORIES);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_CATEGORIES_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CATEGORIES_MODAL);
        return ViewPathConstants.ADMIN_LAYOUT;

    }

    @PostMapping("/categories/edit")
    public String updateCategory(@Valid @ModelAttribute Categories categories,
            BindingResult result,
            RedirectAttributes ra,
            Model model) {
        if (result.hasErrors()) {
            String error = result.getAllErrors().get(0).getDefaultMessage();
            model.addAttribute(MessageConstants.MESSAGE, error);
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("category", categories);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_CATEGORIES);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_CATEGORIES_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CATEGORIES_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;
        }
        try {
            categoryService.update(categories);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Cập nhật thành công");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
            return "redirect:" + UrlConstants.CATEGORIES_ADMIN;
        } catch (IllegalArgumentException e) {
            model.addAttribute(MessageConstants.MESSAGE, e.getMessage());
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);

            model.addAttribute("category", categories);
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_CATEGORIES);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_CATEGORIES_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.CATEGORIES_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;
        }

    }

    @GetMapping("/categories/delete/{id}")
    public String deleteCategory(@PathVariable("id") int id,
            RedirectAttributes ra) {
        categoryService.delete(id);
        ra.addFlashAttribute(MessageConstants.MESSAGE, "Xóa thành công");
        ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
        return "redirect:" + UrlConstants.CATEGORIES_ADMIN;
    }
}
