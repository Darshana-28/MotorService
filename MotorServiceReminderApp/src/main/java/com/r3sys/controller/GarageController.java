package com.r3sys.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.r3sys.dao.GarageDao;
import com.r3sys.dao.VehicleDao;
import com.r3sys.dao.WorkLogDao;
import com.r3sys.model.Garage;
import com.r3sys.model.Vehicle;
import com.r3sys.model.WorkLog;

@Controller
public class GarageController {

    
    ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
    GarageDao garageDao = (GarageDao) context.getBean("garageDao");
    
    
    @RequestMapping("/add-garage")
    public String openAddGarage() {
        return "add-garage"; 
    }

    
    @RequestMapping(path = "/SubmitAddGarage", method = RequestMethod.POST)
    public String addGarage(HttpServletRequest request) {
        String name = request.getParameter("name");
        String contact = request.getParameter("contact");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String pincode = request.getParameter("pincode");
        String latitude = request.getParameter("latitude");
        String longitude = request.getParameter("longitude");

        Garage g = new Garage();
        g.setName(name);
        g.setContact(contact);
        g.setEmail(email);
        g.setAddress(address);
        g.setPincode(pincode);
        g.setLatitude(latitude);
        g.setLongitude(longitude);

        garageDao.insertGarage(g); // assuming this method exists

        return "garage-success"; // JSP showing success + link back to dashboard
    }
    
    @RequestMapping("/viewGarages")
    public String openViewGarages(Model m) {
        List<Garage> allGarages = garageDao.getAllGarages();
        m.addAttribute("allGarages", allGarages);
        return "viewGarages";
    }
    
    
    @RequestMapping("/garage-login")
    public String showGarageLoginForm() {
        return "garage-login"; // JSP at /WEB-INF/views/garage-login.jsp
    }
    @RequestMapping(value = "/GarageSubmitLogin", method = RequestMethod.POST)
    public String garageLogin(HttpServletRequest request) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Garage garage = garageDao.getGarageByEmailAndPassword(email, password);

        if (garage != null) {
            request.getSession().setAttribute("loggedGarage", garage);
            return "garage-dashboard";  // JSP: garage-dashboard.jsp
        } else {
            request.setAttribute("error", "Invalid email or password");
            return "garage-login";     
        }
    }
 
    @RequestMapping("/garage-dashboard")
    public String openGarageDashboard() {
        return "garage-dashboard";
    }
    
    

    
    @RequestMapping("/GarageLogout")
    public String garageLogout(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate(); // End the session
        }
        return "redirect:/"; // Redirect to your main homepage
    }
    
    @RequestMapping("/garage-add-vehicle")
    public String showAddVehicleForm() {
        return "garage-add-vehicle"; // this must match your JSP file name
    }
    @RequestMapping(path = "/SubmitAddVehicle", method = RequestMethod.POST)
    public String addVehicle(HttpServletRequest request) {
        String vehicleNo = request.getParameter("vehicleNo");
        String chassisNo = request.getParameter("chassisNo");
        String name = request.getParameter("name");
        String ownerName = request.getParameter("ownerName");
        String contact = request.getParameter("contact");
        String address = request.getParameter("address");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Vehicle v = new Vehicle();
        v.setVehicleNo(vehicleNo);
        v.setChassisNo(chassisNo);
        v.setName(name);
        v.setOwnerName(ownerName);
        v.setContact(contact);
        v.setAddress(address);
        v.setEmail(email);
        v.setPassword(password);

        // Get garageContact from session (logged in garage)
        HttpSession session = request.getSession(false);
        if (session != null) {
            Garage loggedGarage = (Garage) session.getAttribute("loggedGarage");
            if (loggedGarage != null) {
                v.setContact(loggedGarage.getContact()); // Link to garage
            }
        }

        // Use VehicleDao to save
        ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
        VehicleDao vehicleDao = (VehicleDao) context.getBean("vehicleDao");
        vehicleDao.insertVehicle(v);

        return "redirect:/garage-dashboard"; // Redirect to garage dashboard after adding
    }
    
    @RequestMapping("/garage-search-vehicle")
    public String showSearchForm() {
        return "garage-search-vehicle"; // This will open the search form
    }

    @RequestMapping("/garage-do-search-vehicle")
    public String processSearch(@RequestParam("vehicleNo") String vehicleNo, Model model) {
        Vehicle vehicle = garageDao.getVehicleByNumber(vehicleNo);
        model.addAttribute("vehicle", vehicle);
        return "garage-search-vehicle-result"; // This will show the result
    }
    
    @RequestMapping("/garage-add-worklog")
    public String showAddWorkLogForm() {
        return "garage-add-worklog"; // this must match the JSP name
    }
    @RequestMapping(path = "/SubmitAddWorkLog", method = RequestMethod.POST)
    public String addWorkLog(HttpServletRequest request) {

        String vehicleNo = request.getParameter("vehicleNo");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String address = request.getParameter("address");
        String dueDate = request.getParameter("dueDate");

        WorkLog log = new WorkLog();
        log.setVehicleNo(vehicleNo);
        log.setTitle(title);
        log.setDescription(description);
        log.setDate(date);
        log.setTime(time);
        log.setEmail(email);
        log.setContact(contact);
        log.setAddress(address);
        log.setDueDate(dueDate);

        // Get garage contact from session
        HttpSession session = request.getSession(false);
        if (session != null) {
            Garage loggedGarage = (Garage) session.getAttribute("loggedGarage");
            if (loggedGarage != null) {
                log.setGarageContact(loggedGarage.getContact());
            }
        }

        // Save using DAO
        ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
        WorkLogDao worklogDao = (WorkLogDao) context.getBean("workLogDao");
        worklogDao.insertWorkLog(log);

        return "redirect:/garage-dashboard"; // return to garage dashboard
    }


    @RequestMapping("/garage-search-worklog")
    public String showAndSearchWorkLog(HttpServletRequest request, Model model) {
        String vehicleNo = request.getParameter("vehicleNo");

        if (vehicleNo != null && !vehicleNo.trim().isEmpty()) {
            ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
            WorkLogDao workLogDao = (WorkLogDao) context.getBean("workLogDao");
            List<WorkLog> logs = workLogDao.searchWorkLogByVehicleNo(vehicleNo);
            model.addAttribute("logs", logs);
            model.addAttribute("vehicleNo", vehicleNo);
        }

        return "garage-search-worklog"; // same JSP for both form + result
    }


    @RequestMapping("/garage-view-nearby-expiry-logs")
    public String viewNearbyExpiryLogs(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession(false);
        Garage garage = (Garage) session.getAttribute("loggedGarage");

        if (garage == null) {
            return "redirect:/garage-login";
        }

        String contact = garage.getContact();

        ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
        WorkLogDao workLogDao = (WorkLogDao) context.getBean("workLogDao");

        List<WorkLog> list = workLogDao.getNearbyExpiryLogs(contact);
        model.addAttribute("list", list);

        return "garage-view-nearby-expiry-logs";
    }


    
}


