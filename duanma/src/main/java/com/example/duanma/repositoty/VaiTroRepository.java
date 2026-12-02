package com.example.duanma.repositoty;

import com.example.duanma.entity.VaiTro;
import com.example.duanma.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.Collections;
import java.util.List;

public class VaiTroRepository {
    //get all
    public List<VaiTro> findAll() {
        try (Session session = HibernateUtil.getFACTORY().openSession()){
            return session.createQuery("from VaiTro ORDER BY id DESC").list();
        }catch (Exception e){
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    //get one
    public VaiTro findById(Integer id) {
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            return session.find(VaiTro.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean add(VaiTro vaiTro) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.persist(vaiTro);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(VaiTro vaiTro) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getFACTORY().openSession()) {
            tx = session.beginTransaction();
            session.merge(vaiTro);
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
            VaiTro vaiTro = session.find(VaiTro.class, id);
            if (vaiTro != null) {
                session.remove(vaiTro);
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
