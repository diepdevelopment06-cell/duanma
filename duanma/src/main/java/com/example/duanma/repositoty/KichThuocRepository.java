package com.example.duanma.repositoty;

import com.example.duanma.entity.KichThuoc;
import com.example.duanma.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.Collections;
import java.util.List;

public class KichThuocRepository {
    public List<KichThuoc> findAll() {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.createQuery("FROM KichThuoc ORDER BY id DESC").list();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public KichThuoc findById(Integer id) {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.find(KichThuoc.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean add(KichThuoc kichThuoc) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.persist(kichThuoc);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(KichThuoc kichThuoc) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.merge(kichThuoc);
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
            KichThuoc kichThuoc = session.find(KichThuoc.class, id);
            if (kichThuoc != null) {
                session.remove(kichThuoc);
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
