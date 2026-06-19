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
import java.math.BigDecimal;
import java.util.List;
import model.OrderDetails;
import org.springframework.stereotype.Repository;

/**
 *
 * @author admin
 */
@Repository
public class OrderDetailsRepository {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("cakeManager");

    public void create(OrderDetails details) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(details);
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

    public void update(OrderDetails details) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.merge(details);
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
            OrderDetails o = em.find(OrderDetails.class, id);
            em.remove(o);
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

    // Tìm sản phẩm trong giỏ hàng cụ thể
    public OrderDetails findByOrderAndProduct(int orderId, int productId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select o from OrderDetails o "
                    + "where o.orderId.orderId = :oid "
                    + "and o.productId.productId = :pid",
                    OrderDetails.class
            ).setParameter("oid", orderId)
                    .setParameter("pid", productId)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);
        } finally {
            em.close();
        }
    }

    // Lấy toàn bộ sản phẩm trong đơn hàng
    // ấy toàn bộ các dòng OrderDetails thuộc về một đơn hàng (Orders) có orderId
    public List<OrderDetails> findByOrder(int orderId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select o from OrderDetails o "
                    + "where o.orderId.orderId = :oid",
                    OrderDetails.class
            ).setParameter("oid", orderId)
                    .getResultList();

        } finally {
            em.close();
        }
    }

    public OrderDetails findById(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(OrderDetails.class, id);
        } finally {
            em.close();
        }
    }

    // lấy tất cả đơn hàng có chứa sản phẩm cụ thể
    // vd sp nay co trg nhg don nap
    public List<OrderDetails> findByProduct(int productId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select o from OrderDetails o "
                    + "where o.productId.productId = :pid",
                    OrderDetails.class
            ).setParameter("pid", productId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // tính tổng tiền của đơn
    public BigDecimal caculateCartTotal(int orderId) {
        EntityManager em = emf.createEntityManager();
        try {
            BigDecimal results = em.createQuery(
                    "Select sum(o.quantity * o.price) from OrderDetails o "
                    + "where o.orderId.orderId = :oid",
                    BigDecimal.class
            ).setParameter("oid", orderId)
                    .getSingleResult();
            return results != null ? results : BigDecimal.ZERO;
        } finally {
            em.close();
        }

    }

    // đếm số lượng sản phẩm có trg đơn
    public Long countItemsByOrder(int orderId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("Select count(o) from OrderDetails o "
                    + "where o.orderId.orderId = :oid",
                    Long.class
            ).setParameter("oid", orderId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    //Tổng số sản phẩm trong đơn hàng
    public Long sumQuantityByOrder(int orderId) {
        EntityManager em = emf.createEntityManager();
        try {
            Long results = em.createQuery("Select sum(o.quantity) from OrderDetails o "
                    + "where o.orderId.orderId = :oid",
                    Long.class
            ).setParameter("oid", orderId)
                    .getSingleResult();
            return results != null ? results : 0L;
        } finally {
            em.close();
        }
    }

    // xóa tất cả trong 1 chi tiết đơn hàng
    public void deleteByOrder(int orderId) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.createQuery("Delete from OrderDetails o "
                    + "where o.orderId.orderId = :oid"
            ).setParameter("oid", orderId)
                    .executeUpdate();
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

    public List<Object[]> getTopSellingProducts(int limit) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                    "SELECT o.productId, "
                    + "       o.productId.productName, "
                    + 
                    "       SUM(o.quantity) as totalSold, "
                    + "       SUM(o.quantity * o.price) as revenue "
                    + 
                    "FROM OrderDetails o "
                    + "WHERE o.orderId.status NOT IN ('Cart', 'Cancelled') "
                    + 
                    "GROUP BY o.productId, o.productId.productName "
                    + "ORDER BY revenue DESC", // 
                    Object[].class
            )
                    .setMaxResults(limit)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Double calculateRevenueByProduct(int productId) {
        EntityManager em = emf.createEntityManager();
        try {
            Double results = em.createQuery("Select sum(o.price * o.quantity) OrderDetails o "
                    + "where o.productId.productId = :pid "
                    + "and o.orderId.status in ('Completed','Deliverd')",
                    Double.class
            ).setParameter("pid", productId)
                    .getSingleResult();
            return results != null ? results : 0.0;
        } finally {
            em.close();
        }
    }
}
