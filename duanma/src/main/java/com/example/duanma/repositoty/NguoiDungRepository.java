package com.example.duanma.repositoty;

import com.example.duanma.entity.NguoiDung;
import com.example.duanma.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.Collections;
import java.util.List;

public class NguoiDungRepository {
    public List<NguoiDung> findAll() {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.createQuery("FROM NguoiDung ORDER BY id DESC").list();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public NguoiDung findById(Integer id) {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.find(NguoiDung.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public NguoiDung findByTenDangNhap(String tenDangNhap) {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.createQuery("FROM NguoiDung WHERE tenDangNhap = :username", NguoiDung.class)
                    .setParameter("username", tenDangNhap)
                    .uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean add(NguoiDung nguoiDung) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.persist(nguoiDung);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(NguoiDung nguoiDung) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.merge(nguoiDung);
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
            NguoiDung nguoiDung = session.find(NguoiDung.class, id);
            if (nguoiDung != null) {
                session.remove(nguoiDung);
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
