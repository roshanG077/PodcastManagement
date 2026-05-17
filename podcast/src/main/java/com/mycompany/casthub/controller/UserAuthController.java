package com.mycompany.casthub.controller;

import com.mycompany.casthub.dao.UserDao;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import com.mycompany.casthub.model.Users; 
import org.springframework.beans.factory.annotation.Autowired;

@Controller
public class UserAuthController {
    
    @Autowired
    UserDao dao;
    
    @RequestMapping("/index.fin")
    public String showLanding(){
        return "landing";
    }

    @RequestMapping("/signup.fin")
    public String showSignup(){
        return "index";
    }
    
    @RequestMapping("/login.fin")
    public String showLogin(){
        return "login";
    }
    
    @RequestMapping(value="/register.fin", method = RequestMethod.POST)
    public String Regiter(HttpServletRequest request){
        Users u = new Users();
        u.setName(request.getParameter("name"));
        u.setEmail(request.getParameter("email"));
        u.setPassword(request.getParameter("password"));
        
        dao.saveUser(u);
        
        return "redirect:/login.fin";
    }
    
    @RequestMapping(value="/home.fin", method = RequestMethod.POST)
    public String login(HttpServletRequest request){
        Users u = dao.loginUser(
               request.getParameter("email"),
                request.getParameter("password")
        );
        
        if(u!=null){
            request.getSession().setAttribute("loggedUser", u);
            return "redirect:/home.fin";
        }
        else{
            return "login";
        }
    }
   
}
