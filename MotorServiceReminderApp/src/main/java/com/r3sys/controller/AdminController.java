package com.r3sys.controller;

import javax.servlet.http.HttpServletRequest;

import com.r3sys.dao.GarageDao;
import com.r3sys.dao.VehicleDao;
import com.r3sys.model.Vehicle;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AdminController {

    private GarageDao garageDao; // No @Autowired
    
    // ✅ Setter method for Spring XML injection
    public void setGarageDao(GarageDao garageDao) {
        this.garageDao = garageDao;
    }

    @RequestMapping("/")
    public String openWelcome() {
        return "admin-login";
    }

    @RequestMapping("/admin-login")
    public String openAdminLogin() {
        return "admin-login";
    }

    @RequestMapping(path = "/AdminSubmitLogin", method = RequestMethod.POST)
    public String submitAdminLogin(HttpServletRequest request) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email.equals("admin@gmail.com") && password.equals("admin")) {
            return "admin-dashboard";
        } else {
            request.setAttribute("error", "Invalid Credentials");
            return "admin-login";
        }
    }

 // Delete garage by name
    @RequestMapping("/deleteGarage")
    public String deleteGarage(@RequestParam("name") String name, HttpServletRequest request) {
        garageDao.deleteGarageByName(name);
        return "redirect:/viewGarages"; // refresh list
    }

    @RequestMapping(value = "/SubmitDeleteGarage", method = RequestMethod.POST)
    public String deleteGarage(HttpServletRequest request) {
        String name = request.getParameter("name");

        // Manual bean loading (since you're not using @Autowired)
        ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
        GarageDao garageDao = (GarageDao) context.getBean("garageDao");

        garageDao.deleteGarageByName(name);

        return "redirect:/viewGarages"; // go back to updated list
    }


    @RequestMapping("/admin-dashboard")
    public String openAdminDashboard() {
        return "admin-dashboard";
    }
 // ✅ Search Vehicle - Admin
    @RequestMapping("/admin-search-vehicle")
    public String showSearchForm() {
        return "admin-search-vehicle"; // JSP to show form
    }

    @RequestMapping("/admin-do-search-vehicle")
    public String processSearch(HttpServletRequest request, Model model) {
        String vehicleNo = request.getParameter("vehicleNo");

        ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
        VehicleDao vehicleDao = (VehicleDao) context.getBean("vehicleDao");

        Vehicle vehicle = vehicleDao.getVehicleByNumber(vehicleNo);
        model.addAttribute("vehicle", vehicle);

        return "admin-search-vehicle-result"; // JSP to show result
    }
    

    @RequestMapping(path = "/logout", method = RequestMethod.POST)
    public String logout(HttpServletRequest request) {
        request.getSession().invalidate();
        return "redirect:/";
    }
}
