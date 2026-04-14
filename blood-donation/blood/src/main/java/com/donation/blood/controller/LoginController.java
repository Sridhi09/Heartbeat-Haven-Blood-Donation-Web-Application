package com.donation.blood.controller;

import com.donation.blood.service.EmailService;

import java.security.SecureRandom;
import java.time.Duration;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

import javax.mail.MessagingException;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.donation.blood.entities.User;
import com.donation.blood.repository.UserRepository;


@Controller
public class LoginController {
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private EmailService emailService;
    
    @PostMapping(path = "/register")
    public String registerUser(@ModelAttribute User user, Model model, RedirectAttributes redirectAttributes) {
        User existingUser = userRepository.findByEmailId(user.getEmail());
        
        if (existingUser != null && existingUser.isVerified()) {
            model.addAttribute("errorMessage", "User with this email already exists and is verified!");
            return "register"; // Return to the registration page with an error
        }
        
        String otp = generateOtp();
        
        if (existingUser == null) {
            // New user registration
            user.setOtp(otp);
            user.setVerified(false);
            user.setOtpGeneratedTime(LocalDateTime.now());
        } else {
             // Existing but unverified user - update OTP
             existingUser.setOtp(otp);
             existingUser.setOtpGeneratedTime(LocalDateTime.now());
             user = existingUser; // Use the existing user object
        }
        
        try {
        	String emailBody = "Hello User,\n"
        			+ "Your OTP to verify your email in our <h1>HeartBeat Haven</h1> to donate your blood is: <h1>" + otp + "</h1>./n/n"
        			+ "Donate Blood, Sve Lives!";
        	emailService.sendEmail(user.getEmail(), "Verify your Email", emailBody);
        	userRepository.save(user); // Save user (new or updated)

            // --- IMPORTANT: Re-render the SAME page with OTP field visible ---
            model.addAttribute("otpSent", true); // Flag to tell JSP to show OTP field
            model.addAttribute("email", user.getEmail()); // Pass email needed for OTP verification step
            model.addAttribute("successMessage", "Registration initiated. OTP sent to " + user.getEmail());
            return "register"; // Return the name of the registration view
        } catch (MessagingException e) {
        	System.err.println("Failed to send OTP to "+ user.getEmail() + ": " + e.getMessage());
        	model.addAttribute("errorMessage", "Please contact support");
        	if (existingUser == null) {
//                 Optionally delete the user if OTP sending fails on first try?
                 userRepository.delete(user);
            }
        	return "register";
        }
        
    }
    
    private String generateOtp() {
    	SecureRandom random = new SecureRandom();
    	int otp = 100000 + random.nextInt(900000);
    	return String.valueOf(otp);
    }
    
    @PostMapping("/verify-on-register")
    public String verifyOtpOnRegister(@RequestParam String email, @RequestParam String otp, Model model, RedirectAttributes redirectAttributes) {
        User user = userRepository.findByEmailId(email);

        if (user == null) {
            model.addAttribute("errorMessage", "User not found. Please register again.");
            model.addAttribute("otpSent", false);
            return "register";
        }

        if (user.isVerified()) {
             redirectAttributes.addFlashAttribute("successMessage", "Account already verified. Please login.");
             return "login";
        }

        // Check OTP expiry
        LocalDateTime otpGeneratedTime = user.getOtpGeneratedTime();
        if (otpGeneratedTime == null || Duration.between(otpGeneratedTime, LocalDateTime.now()).toMinutes() > 10) {
             model.addAttribute("errorMessage", "OTP has expired. Please register again to get a new one.");
             model.addAttribute("otpSent", false);
             return "register";
        }

        // Check if OTP matches
        if (user.getOtp() != null && user.getOtp().equals(otp)) {
            // OTP is correct
            user.setVerified(true);
            user.setOtp(null); // Clear OTP
            user.setOtpGeneratedTime(null);
            userRepository.save(user);

            model.addAttribute("successMessage", "Verification successful! Please log in.");
            return "login"; // Redirect to login on success
        } else {
            // Incorrect OTP
            model.addAttribute("errorMessage", "Invalid OTP. Please try again.");
            model.addAttribute("otpSent", true); // Keep OTP field visible
            model.addAttribute("email", email); // Keep email available
            return "register"; // Show register page again with error and OTP field
        }
    }
    
    @PostMapping("/login")
    public String loginUser(@RequestParam String email, @RequestParam String password, @RequestParam String captchaInput, Model model, HttpSession session) {
        String sessionCaptcha = (String) session.getAttribute("captchaCode");
        session.removeAttribute("captchaCode");
        
        if (sessionCaptcha == null || captchaInput.isEmpty() || !captchaInput.equalsIgnoreCase(sessionCaptcha)) {
        	model.addAttribute("errorMessage", "Invalid CAPTCHA code!");
        	model.addAttribute("email", email);
        	return "login";
        }
        
        User existingUser = userRepository.findByEmailId(email);

        if (existingUser != null && existingUser.getPassword().equals(password)) {
            // Pass user details to the JSP
        	if (!existingUser.isVerified()) {
        		model.addAttribute("errorMessage", "Account not verified.");
        		return "login";
        	}
            session.setAttribute("loggedInUser", existingUser.getUsername());
            return "redirect:/home"; // Redirect to a welcome or dashboard page
        }

        // Add error message to the model
        model.addAttribute("errorMessage", "Invalid email or password!");
        return "login"; // Stay on the login page with an error
    }
    
    @GetMapping("/logout")
    public String logoutUser(HttpSession session) {
        session.invalidate(); // Invalidate the session
        return "redirect:/home"; // Redirect to login page
    }
    
    @GetMapping("/postal-api")
    public ResponseEntity<Map<String, Object>> getCityByPin(@RequestParam String pin) {
        String apiUrl = "https://api.postalpincode.in/pincode/" + pin;
        RestTemplate restTemplate = new RestTemplate();

        try {
            // Make the API call
            ResponseEntity<Object[]> response = restTemplate.getForEntity(apiUrl, Object[].class);

            if (response.getStatusCode().is2xxSuccessful() && response.getBody() != null) {
                Object[] responseBody = response.getBody();

                // Parse the response as an array
                for (Object entry : responseBody) {
                	@SuppressWarnings("unchecked")
                    Map<String, Object> entryMap = (Map<String, Object>) entry;
                    String status = (String) entryMap.get("Status");

                    if ("Success".equalsIgnoreCase(status)) {
                    	@SuppressWarnings("unchecked")
                        List<Map<String, String>> postOffices = (List<Map<String, String>>) entryMap.get("PostOffice");

                        if (postOffices != null && !postOffices.isEmpty()) {
                            // Extract cities from the PostOffice list
                            List<String> cities = postOffices.stream()
                                    .map(postOffice -> postOffice.get("Name")) // Adjust key based on actual API response
                                    .distinct()
                                    .toList();
                            
                            return ResponseEntity.ok(Map.of("pin", pin, "cities", cities));
                        }
                        return ResponseEntity.ok(Map.of("pin", pin, "cities", List.of("No cities found")));
                    }
                }
                return ResponseEntity.status(400).body(Map.of("message", "Invalid response from postal API"));
            }
            return ResponseEntity.status(response.getStatusCode())
                    .body(Map.of("message", "Failed to fetch cities from the postal API"));
        } catch (Exception e) {
            return ResponseEntity.status(500).body(Map.of("message", "Error fetching cities", "error", e.getMessage()));
        }
    }

}
