package com.donation.blood.controller;

import java.time.Instant;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Map;

import javax.mail.MessagingException;
import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.donation.blood.entities.Donor;
import com.donation.blood.entities.Requests;
import com.donation.blood.modal.FindBlood;
import com.donation.blood.repository.DonorRepository;
import com.donation.blood.repository.RequestRepository;
import com.donation.blood.repository.SequenceRepository;
import com.donation.blood.service.EmailService;

@CrossOrigin
@Controller
public class DonationController {

	@Autowired
	private DonorRepository donorRepository;
	
	@Autowired
	private RequestRepository requestRepository;

	@Autowired
	private LoginController login;

//	@Autowired
//	private AppController app;

	@Autowired
	private SequenceRepository sequenceRepository;

	@Autowired
	private EmailService emailService;

	@PostMapping(path = "/addDonor")
	public String registerUser(@ModelAttribute Donor donor, Model model) throws MessagingException {
		try {
			Donor existingDonor = donorRepository.findByEmailOrAadhaar(donor.getEmail(), donor.getAadhaarNo());
			donor.setLastDate(new Date());
			if (existingDonor != null) {
				// Calculate the date two months ago
				Calendar calendar = Calendar.getInstance();
				calendar.add(Calendar.MONTH, -2);
				Date twoMonthsAgo = calendar.getTime();

				// Check if the last donation date is within the last two months
				if (existingDonor.getLastDate() != null && existingDonor.getLastDate().after(twoMonthsAgo)) {
					model.addAttribute("errorMessage", "Donor with this Aadhaar or email has already donated blood within last two months.");
					return "newDonor"; // Return to the registration page with an error
				}
				donor.setId(existingDonor.getId());
			}

			String uniqueId = generateId(donor.getName(), "DO");
			donor.setBookingId(uniqueId);
		} catch (Exception e) {
			model.addAttribute("errorMessage", "Invalid Aadhaar or email");
			return "newDonor";
		}
		donor = donorRepository.save(donor);
		model.addAttribute("successMessage", "Donor registration successful!");
		model.addAttribute("actionType", "blood donation registration");
		model.addAttribute("bookingId", donor.getBookingId());

		String subject = "Blood Donation Registration Successful!";
		String body = "<h3>Hello " + donor.getName() + ",</h3>" + "<h3>Congratulations!</h3>\n"
				+ "			<p>We’re delighted to confirm your <strong>blood donation registration</strong>. Thank you for your valuable contribution and trust in our services!</p>\r\n"
				+ "			<p><strong>Your Unique ID:</strong> <span style=\"color: blue; font-weight: bold;\">" + donor.getBookingId() + "</span></p>\r\n"
				+ "			<p>Please visit your nearest health center at your earliest convenience. Present this Unique ID to the concerned authority for a smooth and hassle-free donation process.</p>\r\n"
				+ "			<p>We kindly request you to follow all provided instructions and comply with the necessary guidelines to ensure a seamless process. Your cooperation is greatly appreciated.</p>\r\n"
				+ "			<p>Thank you for making a difference. Together, we can save lives!</p>"
				+ "			<p>Regards,<br>HEARTBEAT HAVEN</p>";

		emailService.sendEmail(donor.getEmail(), subject, body);
		return "successPage"; // Redirect to the login page after successful registration
	}
	
	public String addDonor(@ModelAttribute Donor donor, Model model) {
        try {
            System.out.println("Received donor data: " + donor); // Check logs
             donor = donorRepository.save(donor); // Save the donor including the hospital name
             model.addAttribute("successMessage", "Donor registration successful!");
             return "redirect:/success"; // Redirect to a success page
         } catch(Exception e) {
             System.err.println("Error saving donor: " + e.getMessage());
             model.addAttribute("errorMessage", "Donor registration failed. Please try again.");
             return "newDonor"; // Return to the form with an error message
         }
    }

	@GetMapping(path = "/checkBloodAvailability")
	public String checkBloodAvailability(@ModelAttribute FindBlood request, @RequestParam(required = false) String city,  Model model) {
		String pin = request.getPin();
		String bloodGroup = request.getBloodGroup();

		// Call the getCityByPin method
		ResponseEntity<Map<String, Object>> response = login.getCityByPin(pin);

		if (response.getStatusCode().is2xxSuccessful()) {
			Map<String, Object> responseBody = response.getBody();

			if (responseBody != null && responseBody.containsKey("cities")) {
				@SuppressWarnings("unchecked")
				List<String> cities = (List<String>) responseBody.get("cities");

				// If cities are found, navigate to show-result page
				if (!cities.isEmpty() && !cities.get(0).equals("No cities found")) {
					model.addAttribute("pin", pin);
					model.addAttribute("cities", cities);
					model.addAttribute("bloodGroup", bloodGroup);
					model.addAttribute("selectedCity", city);

					List<Object[]> matchingResult = donorRepository.getDonorsByBgroup(pin, bloodGroup);
					if (matchingResult != null && !matchingResult.isEmpty()) {
						model.addAttribute("result", matchingResult);
					} else {
				        model.addAttribute("errorMessage", "No hospitals have this blood group in your area.");
				    }
					
					List<Object[]> bloodGroupCounts = donorRepository.countBloodGroupsByHospital(pin);
					model.addAttribute("groupCounts", bloodGroupCounts);

					List<Object[]> hospitalDetails = donorRepository.getHospitalDonorDetails(pin, bloodGroup, city);
					model.addAttribute("hospitalList", hospitalDetails);

					return "result";
				}
			}
		}

		// If no cities or an error occurred, stay on the input page with an error message
		model.addAttribute("errorMessage", "Please enter a valid pin code.");
		return "needBlood";
	}

	@PostMapping(path = "/saveRequest")
	public String saveRequest(@ModelAttribute Requests request, Model model) throws MessagingException {
		String uniqueId = generateId(request.getName(), "RE");
		request.setBookingId(uniqueId);
		request.setBookingDate(new Date());
		request = requestRepository.save(request);
		if (request != null) {
			model.addAttribute("successMessage", "Request saved successfully!");
			model.addAttribute("actionType", "blood requisition request");
			model.addAttribute("bookingId", request.getBookingId());

			String subject = "Request Received Successfully!";
			String body = "<h3>Hello " + request.getName() + ",</h3>" + "<h3>Congratulations!</h3>\n"
					+ "			<p>We’re delighted to confirm your <strong>blood requisition request</strong>. Thank you for your valuable contribution and trust in our services!</p>\r\n"
					+ "			<p><strong>Your Unique ID:</strong> <span style=\"color: blue; font-weight: bold;\">" + request.getBookingId() + "</span></p>\r\n"
					+ "			<p>Please visit your nearest health center at your earliest convenience. Present this Unique ID to the concerned authority to proceed smoothly with your blood requisition request.</p>\r\n"
					+ "			<p>We kindly request you to follow all provided instructions and comply with the necessary guidelines to ensure a seamless process. Your cooperation is greatly appreciated.</p>\r\n"
					+ "			<p>Thank you for making a difference. Together, we can save lives!</p>"
					+ "			<p>Regards,<br>HEARTBEAT HAVEN</p>";

	        emailService.sendEmail(request.getEmail(), subject, body);
			return "successPage";
		}
		model.addAttribute("errorMessage", "Error while sending request");
		return "request";
	}

	private String generateId(String name, String type) {
		if (name != null && name.length() >= 2) {
			String initials = name.substring(0, 2).toUpperCase();
			String datestamp = Instant.now().toString().substring(0, 10).replace("-", ""); // YYYYMMDD
			return (initials + getNextSequenceValue("record_sequence") + type + datestamp);
		} else {
			throw new IllegalArgumentException("Name must have at least 2 characters.");
		}
	}

	@Transactional
	private String getNextSequenceValue(String sequenceId) {
		// Increment the sequence
		sequenceRepository.incrementSequence(sequenceId);

		// Retrieve the updated value
		return String.format("%04d", sequenceRepository.getLastValue(sequenceId));
	}

}
