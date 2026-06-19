/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package repository;

import jakarta.persistence.Entity;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import java.util.List;
import model.Roles;
import model.Users;
import org.springframework.stereotype.Repository;

/**
 *
 * @author admin
 */
@Repository

public class UsersRepository {

    @PersistenceContext
    private EntityManager em;
    
    // Hoặc dùng constructor injection để dễ test:
    private final EntityManagerFactory emf;
    
    public UsersRepository(EntityManagerFactory emf) {
        this.emf = emf;
    }

    public void create(Users users) {
        EntityManager em = emf.createEntityManager();

        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(users);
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

    public void update(Users users) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.merge(users);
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
            Users u = em.find(Users.class, id);
            em.remove(u);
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

    public Users findByMail(String email) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                    "SELECT u FROM Users u WHERE u.email = :email", Users.class)
                    .setParameter("email", email)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);

        } finally {
            em.close();
        }
    }

    public Roles findRoleByid(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Roles.class, id);
        } finally {
            em.close();
        }
    }

    public List<Users> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select u FROM Users u", Users.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Users getById(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Users.class, id);
        } finally {
            em.close();
        }
    }

    public long countUser() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select count(u) from Users u "
                    + "where u.roleId.roleId = 2",
                    Long.class
            ).getSingleResult();
        } finally {
            em.close();
        }
    }
}
