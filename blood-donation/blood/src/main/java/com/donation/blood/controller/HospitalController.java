package com.donation.blood.controller;

import com.donation.blood.entities.Hospitals;
import com.donation.blood.service.HospitalService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model; // Keep if you still have the /hospitals page
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
public class HospitalController {

    private static final Logger log = LoggerFactory.getLogger(HospitalController.class);

    @Autowired
    private HospitalService hospitalService; 

    // Optional: Keep this if you want a page to display ALL hospitals
    @GetMapping("/hospitals")
    public String showAllHospitalsPage(Model model) {
        List<Hospitals> hospitals = hospitalService.getHospitals();
        if (hospitals == null || hospitals.isEmpty()) {
             model.addAttribute("apiError", "Could not fetch hospital data at this time.");
        }
        model.addAttribute("hospitals", hospitals);
        return "hospitals"; 
    }

    
    @GetMapping("/hospitals-by-filters") 
    @ResponseBody
    public ResponseEntity<Map<String, String>> findHospitalsByPincodeAndCity(
            @RequestParam Integer pincode,
            @RequestParam String city) { 

        log.info("Received request for hospitals with pincode: {} and city: {}", pincode, city);
        try {
            List<Hospitals> filteredHospitals = hospitalService.getHospitalsByPincodeAndCity(pincode, city);

            Map<String, String> hospitalMap = filteredHospitals.stream()
                    .filter(h -> h.getHospitalName() != null && !h.getHospitalName().trim().isEmpty())
                    .distinct()
                    .collect(Collectors.toMap(
                        Hospitals::getHospitalName,
                        Hospitals::getHospitalName,
                        (existing, replacement) -> existing
                     ));

            log.info("Returning {} unique hospital names for pincode {} and city '{}'", hospitalMap.size(), pincode, city);
            return ResponseEntity.ok(hospitalMap);

        } catch (Exception e) {
            log.error("Error processing request for hospitals by pincode {} and city '{}': {}", pincode, city, e.getMessage(), e);
            return ResponseEntity.internalServerError().body(Collections.singletonMap("error", "Failed to fetch hospitals"));
        }
    }
}