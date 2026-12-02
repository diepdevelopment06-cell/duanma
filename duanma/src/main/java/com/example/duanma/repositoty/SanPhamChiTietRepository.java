package com.example.duanma.repositoty;

import com.example.duanma.entity.SanPhamChiTiet;
import com.example.duanma.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.Collections;
import java.util.List;

public class SanPhamChiTietRepository {
    public List<SanPhamChiTiet> findAll() {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.createQuery("FROM SanPhamChiTiet ORDER BY id DESC").list();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public SanPhamChiTiet findById(Integer id) {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.find(SanPhamChiTiet.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<SanPhamChiTiet> findBySanPhamId(Integer idSanPham) {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.createQuery("FROM SanPhamChiTiet WHERE sanPham.id = :idSp", SanPhamChiTiet.class)
                    .setParameter("idSp", idSanPham)
                    .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public boolean add(SanPhamChiTiet spct) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.persist(spct);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(SanPhamChiTiet spct) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.merge(spct);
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
            SanPhamChiTiet spct = session.find(SanPhamChiTiet.class, id);
            if (spct != null) {
                session.remove(spct);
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
