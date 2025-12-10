package com.r3sys.test;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

import com.r3sys.model.Admin;
import org.hibernate.SessionFactory;
import org.hibernate.Session;

public class TestAdminInsert {
    public static void main(String[] args) {
        ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
        SessionFactory factory = context.getBean("factory", SessionFactory.class);

        Session session = factory.openSession();
        session.beginTransaction();

        Admin admin = new Admin();
        admin.setEmail("admin@gmail.com");
        admin.setPassword("admin");

        session.save(admin);
        session.getTransaction().commit();
        session.close();

        System.out.println(" Admin inserted successfully");
    }
}
