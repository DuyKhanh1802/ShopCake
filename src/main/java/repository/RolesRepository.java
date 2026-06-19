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
import model.Roles;
import model.Users;
import org.springframework.stereotype.Repository;

/**
 *
 * @author admin
 */
@Repository
public class RolesRepository {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("cakeManager");

    public void create(Roles roles) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            em.persist(roles);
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

    public void update(Roles roles) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            em.merge(roles);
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
            Roles r = em.find(Roles.class, id);
            em.remove(r);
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

    public Roles findById(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Roles.class, id);
        } finally {
            em.close();
        }
    }

    public List<Roles> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT r FROM Roles r", Roles.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }
    
    
    public Roles findByRole(String roleName) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                    "SELECT r FROM Roles r WHERE r.roleName = :roleName", Roles.class)
                    .setParameter("roleName", roleName)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);

        } finally {
            em.close();
        }
    }
}
