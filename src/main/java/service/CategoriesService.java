/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import repository.CategoriesRepository;
import java.util.List;
import model.Categories;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author admin
 */
@Service
public class CategoriesService {

    @Autowired
    private CategoriesRepository categorie;

    public void create(Categories categories) {

        Categories existing = categorie.findByName(categories.getCategoryName().trim());
        if (existing != null) {
            throw new IllegalArgumentException("Tên danh mục đã tồn tại!");
        }
        categories.setCategoryName(categories.getCategoryName().trim());
        categorie.create(categories);
    }

    public void update(Categories categories) {
        Categories duplicate = categorie.findByName(categories.getCategoryName().trim());
        if (duplicate != null && !duplicate.getCategoryId().equals(categories.getCategoryId())) {
            throw new IllegalArgumentException("Tên danh mục đã tồn tại!");
        }
        categories.setCategoryName(categories.getCategoryName().trim());
        categorie.update(categories);
    }

    public void delete(int id) {
        Categories categories = categorie.findById(id);
        if (categories == null) {
            throw new IllegalArgumentException("Không tìm thấy danh mục!");
        }
        categorie.delete(id);
    }

    public Categories findById(int id) {
        Categories categories = categorie.findById(id);
        if (categories == null) {
            throw new IllegalArgumentException("Không tìm thấy danh mục này");
        }
        return categories;
    }

    public Categories findByName(String categoryName) {
        if (categoryName == null || categoryName.isEmpty()) {
            return null;
        }
        return categorie.findByName(categoryName);
    }

    public List<Categories> findAll() {
        return categorie.findAll();
    }
}
