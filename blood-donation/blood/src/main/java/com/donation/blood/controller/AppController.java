package com.donation.blood.controller;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AppController {

	@GetMapping("/")
    public String startApp() {
        return "redirect:/home";
    }

    @GetMapping("/login")
    public String showLoginPage() {
        return "login"; // This maps to /WEB-INF/views/login.jsp
    }
    
    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";
    }
    
    @GetMapping("/needBlood")
    public String showBloodPage() {
        return "needBlood";
    }
    
    @GetMapping("/donor")
    public String showEligibilityPage(HttpSession session, Model model) {
    	String username = (String) session.getAttribute("loggedInUser");
    	if(username == null)
    		return "redirect:/login";
    	return "eligibility";
    }
    
    @GetMapping("/request")
    public String showRequestPage() {
        return "request";
    }
    
    @GetMapping("/add-donor")
    public String showDonorPage() {
        return "newDonor";
    }
    
    @GetMapping("/blood-availability")
    public String showAvailabilityPage() {
        return "result";
    }
    
    @GetMapping("/success")
    public String showSuccessPage() {
        return "successPage";
    }

    @GetMapping("/f-a-q-s")
    public String showFAQPage() {
    	return "FAQ";
    }
    
    @GetMapping("contact-us")
    public String showContactPage() {
    	return "contact";
    }

    @GetMapping("/support")
    public String showSupportPage() {
    	return "support";
    }

    @GetMapping("/about-us")
    public String showAboutUsPage() {
    	return "aboutUs";
    }
    
    @GetMapping("/about-blood-donation")
    public String showAboutBloodDonationPage() {
    	return "aboutDonation";
    }
    
    @GetMapping("/about-heartbeat-haven")
    public String showAboutHeartBeatHavenPage() {
    	return "aboutHeartBeat";
    }
    
    @GetMapping("/home")
	public String showHomePage(HttpSession session, Model model) {
	  // Check if user is logged in
	  String username = (String) session.getAttribute("loggedInUser");
	  if (username == null) {
		  model.addAttribute("username", "SIGN IN");
	  } else {
		  // Pass username to the home page
		  model.addAttribute("username", username);
	  }
	  return "home"; // Render home.jsp
	}

    @GetMapping("/loginOrLogout")
    public String loginOrLogout(HttpSession session, Model model) {
    	String username = (String) session.getAttribute("loggedInUser");
  	  if (username == null) {
  		  return "redirect:/login";
  	  }
  	  return "redirect:/logout";
    }
}
