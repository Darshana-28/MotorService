package com.r3sys.dao;

import java.util.List;

import javax.persistence.Query;

import org.hibernate.Hibernate;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import com.r3sys.model.WorkLog;

@Component("workLogDao")
public class WorkLogDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Transactional
    public void insertWorkLog(WorkLog workLog) {
        Session session = sessionFactory.getCurrentSession();
        session.save(workLog);
    }
    
    @Transactional
    public List<WorkLog> searchWorkLogByVehicleNo(String vehicleNo) {
        Session session = sessionFactory.openSession();
        List<WorkLog> list = session.createQuery("from WorkLog where vehicleNo = :vno")
                                    .setParameter("vno", vehicleNo)
                                    .list();
        session.close();
        return list;
    }
    
    
    public List<WorkLog> getNearbyExpiryLogs(String garageContact) {
        Session session = sessionFactory.openSession();
        List<WorkLog> list = null;

        try {
            String hql = "FROM WorkLog WHERE garageContact = :contact AND dueDate BETWEEN :today AND :nextMonth";

            // Today's and +30 days (as String)
            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
            java.util.Date today = new java.util.Date();
            java.util.Calendar c = java.util.Calendar.getInstance();
            c.setTime(today);
            c.add(java.util.Calendar.DAY_OF_MONTH, 30); // +30 days
            String todayStr = sdf.format(today);
            String nextMonthStr = sdf.format(c.getTime());

            Query query = session.createQuery(hql);
            query.setParameter("contact", garageContact);
            query.setParameter("today", todayStr);
            query.setParameter("nextMonth", nextMonthStr);

            list = ((org.hibernate.query.Query) query).list();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            session.close();
        }

        return list;
    }
    
    @Transactional
    public List<WorkLog> getWorkLogsByVehicleNo(String vehicleNo) {
        Session session = sessionFactory.getCurrentSession();
        String hql = "from WorkLog where vehicleNo = :vno";
        Query query = session.createQuery(hql);
        query.setParameter("vno", vehicleNo);
        return query.getResultList();
    }
    }


    

