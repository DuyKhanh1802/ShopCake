/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import java.util.List;
import model.Products;
import model.Users;
import org.springframework.stereotype.Repository;

/**
 *
 * @author admin
 */
@Repository
public class ProductsRepository {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("cakeManager");

    public void create(Products products) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(products);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public void update(Products products) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            em.merge(products);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public void delete(int id) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            Products p = em.find(Products.class, id);
            em.remove(p);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public Products findById(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Products.class, id);
        } finally {
            em.close();
        }
    }

    public List<Products> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT p FROM Products p", Products.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Products> findByCategories(String categoryName) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select p from Products p "
                    + "where p.categoryId.categoryName = :name",
                    Products.class)
                    .setParameter("name", categoryName).getResultList();
        } finally {
            em.close();
        }
    }

    public List<Products> findByName(String key) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("select p from Products p "
                    + "where lower(p.productName) like lower(:key)",
                    Products.class)
                    .setParameter("key", "%" + key + "%").getResultList();
        } finally {
            em.close();
        }
    }
    
     public Products findByNameExsit(String productName) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                    "SELECT p FROM Products p WHERE p.productName = :productName", Products.class)
                    .setParameter("productName", productName)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);

        } finally {
            em.close();
        }
    }
    public long countAllProduct() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select count(p) from Products p ",
                    Long.class
            ).getSingleResult();
        } finally {
            em.close();
        }
    }

    public long countProductInStock() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select count(p) from Products p "
                    + "where p.stockQuantity > 0",
                    Long.class
            ).getSingleResult();
        } finally{
            em.close();
        }
    }
}
