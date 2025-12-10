package com.r3sys.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.r3sys.model.Garage;
import com.r3sys.model.Vehicle;

import java.util.List;

import javax.management.Query;
import javax.transaction.Transactional;
import javax.websocket.Session;

@Component
public class GarageDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    @Transactional
    public void insertGarage(Garage garage) {
        hibernateTemplate.save(garage);
    }
    
 // View all garages
    public List<Garage> getAllGarages() {
        return hibernateTemplate.loadAll(Garage.class);
    }
    
    @Transactional
    public void deleteGarageByName(String name) {
    	List<Garage> list = (List<Garage>) hibernateTemplate.find("from Garage where name = ?1", name);

        if (!list.isEmpty()) {
            hibernateTemplate.delete(list.get(0));
        }
    }
    
    @Transactional
    public Garage getGarageByEmailAndPassword(String email, String password) {
        String hql = "from Garage where email = :email and password = :password";
        List<Garage> list = (List<Garage>) hibernateTemplate.findByNamedParam(
            hql,
            new String[] { "email", "password" },
            new Object[] { email, password }
        );
        return list.isEmpty() ? null : list.get(0);
    }
   
    @Transactional
    public Vehicle getVehicleByNumber(String vehicleNo) {
        List<Vehicle> list = (List<Vehicle>) hibernateTemplate.findByNamedParam(
            "from Vehicle where vehicleNo = :vehicleNo", 
            "vehicleNo", 
            vehicleNo
        );

        if (list != null && !list.isEmpty()) {
            return list.get(0);
        }
        return null;
    }


    
}
