package com.example.duanma.repositoty;

import com.example.duanma.entity.SanPham;
import com.example.duanma.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.Collections;
import java.util.List;

public class SanPhamRepository {

    public List<SanPham> findAll() {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.createQuery("FROM SanPham ORDER BY id DESC").list();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public SanPham findById(Integer id) {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.find(SanPham.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<SanPham> searchByName(String keyword) {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.createQuery("FROM SanPham WHERE tenSanPham LIKE :kw ORDER BY id DESC", SanPham.class)
                    .setParameter("kw", "%" + keyword + "%")
                    .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public boolean add(SanPham sanPham) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.persist(sanPham);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(SanPham sanPham) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.merge(sanPham);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(Integer id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            SanPham sanPham = session.find(SanPham.class, id);
            if (sanPham != null) {
                session.remove(sanPham);
                tx.commit();
                return true;
            }
            return false;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;
        }
    }
}
