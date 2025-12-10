package com.r3sys.dao;

import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.r3sys.model.Vehicle;
import com.r3sys.model.WorkLog;

@Component
public class VehicleDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    @Autowired
    private SessionFactory sessionFactory;

    @Transactional
    public void insertVehicle(Vehicle vehicle) {
        hibernateTemplate.save(vehicle);
    }

    public Vehicle getVehicleByNumberAndPassword(String vehicleNo, String password) {
        List<Vehicle> list = (List<Vehicle>) hibernateTemplate.find(
            "from Vehicle where vehicleNo = ?0 and password = ?1", vehicleNo, password
        );

        if (list != null && !list.isEmpty()) {
            return list.get(0);
        } else {
            return null;
        }
    }
    public List<WorkLog> getNearbyExpiryLogsByVehicle(String vehicleNo) {
        Session session = sessionFactory.openSession();
        List<WorkLog> list = null;

        try {
            String hql = "FROM WorkLog WHERE vehicleNo = :vno AND dueDate >= :today AND dueDate <= :next30";

            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
            java.util.Date today = new java.util.Date();

            java.util.Calendar c = java.util.Calendar.getInstance();
            c.setTime(today);
            c.add(java.util.Calendar.DAY_OF_MONTH, 30); // +30 days
            String todayStr = sdf.format(today);
            String next30Str = sdf.format(c.getTime());

            Query query = session.createQuery(hql);
            query.setParameter("vno", vehicleNo);
            query.setParameter("today", todayStr);
            query.setParameter("next30", next30Str);

            list = ((org.hibernate.query.Query) query).list();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            session.close();
        }

        return list;
    }
    
    public List<WorkLog> getExpiredLogs(String vehicleNo) {
        Session session = sessionFactory.openSession();
        List<WorkLog> list = null;

        try {
            String hql = "FROM WorkLog WHERE vehicleNo = :vehicleNo AND dueDate < :today";
            Query query = session.createQuery(hql);
            query.setParameter("vehicleNo", vehicleNo);
            query.setParameter("today", new java.util.Date());

            list = query.list();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            session.close();
        }

        return list;
    }

    @Transactional
    public Vehicle getVehicleByNumber(String vehicleNo) {
        Session session = sessionFactory.getCurrentSession();
        String hql = "FROM Vehicle WHERE vehicleNo = :vehicleNo";
        Query<Vehicle> query = session.createQuery(hql, Vehicle.class);
        query.setParameter("vehicleNo", vehicleNo);
        return query.uniqueResult();
    }


}
