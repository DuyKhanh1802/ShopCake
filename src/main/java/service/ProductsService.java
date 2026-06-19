/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import java.math.BigDecimal;
import repository.ProductsRepository;
import java.util.List;
import model.Products;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author admin
 */
@Service
public class ProductsService {

    @Autowired
    private ProductsRepository product;

    public void create(Products products) {
        Products existingProducts = product.findByNameExsit(products.getProductName());
        if (existingProducts != null) {
            throw new IllegalArgumentException("Tên sản phẩm không được trùng");
        }

        product.create(products);
    }

    public void update(Products products) {
        Products existingProduct = product.findById(products.getProductId());
        if (existingProduct == null) {
            throw new IllegalArgumentException("Sản phẩm không tồn tại!");
        }

        Products duplicateName = product.findByNameExsit(products.getProductName());
        if (duplicateName != null && !duplicateName.getProductId().equals(products.getProductId())) {
            throw new IllegalArgumentException("Tên sản phẩm không được trùng");
        }
        product.update(products);
    }

    public void delete(int id) {
        Products products = product.findById(id);
        if (product == null) {
            throw new IllegalArgumentException("Không tìm thấy sản phẩm!");
        }
        product.delete(id);
    }

    public Products findById(int id) {
        return product.findById(id);
    }

    public List<Products> findAll() {
        return product.findAll();
    }

    public List<Products> findByCategories(String categoryName) {
        return product.findByCategories(categoryName);
    }

    public List<Products> findByName(String key) {
        return product.findByName(key);
    }

    public long countAllProducts() {
        return product.countAllProduct();
    }

    public long countProductInStock() {
        return product.countProductInStock();
    }
}
