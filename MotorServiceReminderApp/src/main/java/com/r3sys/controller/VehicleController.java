package com.r3sys.controller;

import javax.servlet.http.HttpSession;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

import com.r3sys.dao.VehicleDao;
import com.r3sys.dao.WorkLogDao;
import com.r3sys.model.Vehicle;
import com.r3sys.model.WorkLog;

@Controller
public class VehicleController {

    @RequestMapping("/vehicle-login")
    public String showLoginForm() {
        return "vehicle-login";
    }

    @RequestMapping(value = "/vehicle-login-check", method = RequestMethod.POST)
    public String loginCheck(@RequestParam("vehicleNo") String vehicleNo,
                             @RequestParam("password") String password,
                             HttpServletRequest request,
                             Model model) {

        ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
        VehicleDao vehicleDao = (VehicleDao) context.getBean("vehicleDao");

        Vehicle vehicle = vehicleDao.getVehicleByNumberAndPassword(vehicleNo, password);

        if (vehicle != null) {
            HttpSession session = request.getSession();
            session.setAttribute("loggedVehicle", vehicle);
            return "vehicle-dashboard";
        } else {
            model.addAttribute("error", "Invalid Vehicle Number or Password.");
            return "vehicle-login";
        }
    }

    @RequestMapping("/vehicle-dashboard")
    public String showDashboard() {
        return "vehicle-dashboard";
    }
    
    
    
    @RequestMapping("/vehicle-view-expiry")
    public String viewNearbyExpiryLogsByVehicle(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession(false);
        Vehicle vehicle = (Vehicle) session.getAttribute("loggedVehicle");

        if (vehicle == null) {
            return "redirect:/vehicle-dashboard";
        }

        String vehicleNo = vehicle.getVehicleNo();

        ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
        VehicleDao vehicleDao = (VehicleDao) context.getBean("vehicleDao");

        List<WorkLog> list = vehicleDao.getNearbyExpiryLogsByVehicle(vehicleNo);
        model.addAttribute("list", list);

        return "vehicle-view-expiry";  // JSP page
    }
    
    
    
    @RequestMapping("/vehicle-view-worklogs")
    public String viewWorkLogsByVehicle(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession(false);
        Vehicle vehicle = (Vehicle) session.getAttribute("loggedVehicle");

        if (vehicle == null) {
            return "redirect:/vehicle-dashboard";
        }

        String vehicleNo = vehicle.getVehicleNo();

        ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
        WorkLogDao workLogDao = (WorkLogDao) context.getBean("workLogDao");

        List<WorkLog> list = workLogDao.getWorkLogsByVehicleNo(vehicleNo);
        model.addAttribute("list", list);

        return "vehicle-view-worklogs"; 
    }

    @RequestMapping("/vehicle-logout")
    public String logoutVehicle(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate(); // Clear session
        }
        return "redirect:/"; 
    }

}
