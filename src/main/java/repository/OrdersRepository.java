/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.criteria.Order;
import java.util.List;
import model.Orders;
import org.springframework.stereotype.Repository;

/**
 *
 * @author admin
 */
@Repository
public class OrdersRepository {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("cakeManager");

    public void create(Orders orders) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(orders);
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

    public void update(Orders orders) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.merge(orders);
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
            Orders o = em.find(Orders.class, id);
            em.merge(o);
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

    // lấy gior hàng hiện tại của user(status = cart)
    public Orders findCartByUser(int userId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select o from Orders o "
                    + "where o.userId.userId = :uid "
                    + "and o.status = 'Cart'",
                    Orders.class
            ).setParameter("uid", userId)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);
        } finally {
            em.close();
        }
    }

    public Orders findById(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Orders.class, id);
        } finally {
            em.close();
        }
    }

    // lấy tất cả đơn hàng(status != cart)
    public List<Orders> findOrderByUser(int userId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select o from Orders o "
                    + "where o.userId.userId = :uid "
                    + "and o.status != 'Cart' "
                    + "ORDER BY o.orderDate DESC",
                    Orders.class
            ).setParameter("uid", userId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // lay het
    public List<Orders> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select o from Orders o "
                    + "Where o.status != 'Cart' "
                    + "ORDER BY o.orderDate DESC",
                    Orders.class
            ).getResultList();
        } finally {
            em.close();
        }
    }

    // lay theo trang thai
    public List<Orders> findByStatus(String status) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select o from Orders o "
                    + "Where o.status = :status "
                    + "ORDER BY o.orderDate DESC",
                    Orders.class
            ).setParameter("status", status)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // đếm tong số đơn 
    public Long countAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select count(o) form Orders o "
                    + "where o.status != 'Cart'",
                    Long.class
            ).getSingleResult();

        } finally {
            em.close();
        }
    }

    // dem don hang cua user
    public Long countByUser(int userId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select count(o) from Orders o "
                    + "where o.userId.userId = :uid "
                    + "and o.status != 'Cart'",
                    Long.class
            ).setParameter("uid", userId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    // tinh tong tien doanh thu
    public Double calculateTotalRevenue() {
        EntityManager em = emf.createEntityManager();
        try {
            Double result = em.createQuery(
                    "SELECT SUM(o.totalPrice) FROM Orders o "
                    + "WHERE o.status IN ('Completed', 'Delivered')",
                    Double.class
            )
                    .getSingleResult();

            return result != null ? result : 0.0;
        } finally {
            em.close();
        }
    }

    public List<Orders> findAllOrderExceptXCart() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select o from Orders o "
                    + "where o.status != 'Cart'",
                    Orders.class
            ).getResultList();

        } finally {
            em.close();
        }
    }

    public List<Orders> finfRecentOrder(int limit) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select o from Orders o "
                    + "where o.status != 'Cart' "
                    + "order by o.orderDate desc",
                    Orders.class
            ).setMaxResults(limit)
             .getResultList();
        } finally {
            em.close();
        }
    }
    

}
