package com.r3sys.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.r3sys.model.Admin;

@Component
public class AdminDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
        this.hibernateTemplate = hibernateTemplate;
    }

    // Add Admin
    @Transactional
    public int insert(Admin admin) {
        return (Integer) hibernateTemplate.save(admin);
    }

    // Get one Admin by ID
    public Admin getAdmin(int adminId) {
        return hibernateTemplate.get(Admin.class, adminId);
    }

    // Get all Admins
    public List<Admin> getAllAdmins() {
        return hibernateTemplate.loadAll(Admin.class);
    }

    // Delete Admin
    @Transactional
    public void deleteAdmin(int adminId) {
        Admin admin = hibernateTemplate.get(Admin.class, adminId);
        if (admin != null) {
            hibernateTemplate.delete(admin);
        }
    }

    // Update Admin
    @Transactional
    public void updateAdmin(Admin admin) {
        hibernateTemplate.update(admin);
    }

    // (Optional) Getter for debug/log
    public HibernateTemplate getHibernateTemplate() {
        return hibernateTemplate;
    }
}
