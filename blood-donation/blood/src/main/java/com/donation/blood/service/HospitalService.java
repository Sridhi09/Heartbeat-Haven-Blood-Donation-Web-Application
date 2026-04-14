package com.donation.blood.service;

import com.donation.blood.entities.Hospitals;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpMethod;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClientException;
import org.springframework.web.client.RestTemplate;

import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors; // Import Collectors

@Service
public class HospitalService {

    private static final Logger log = LoggerFactory.getLogger(HospitalService.class);
    private static final String HOSPITAL_API_URL = "https://sheet2api.com/v1/sCyIADF9TBe7/hospital";

    @Autowired
    private RestTemplate restTemplate;

    // Keep the existing method to get all hospitals
    public List<Hospitals> getHospitals() {
        log.info("Attempting to fetch all hospital data from API: {}", HOSPITAL_API_URL);
        try {
            ResponseEntity<List<Hospitals>> response = restTemplate.exchange(
                    HOSPITAL_API_URL,
                    HttpMethod.GET,
                    null,
                    new ParameterizedTypeReference<List<Hospitals>>() {}
            );

            if (response.getStatusCode().is2xxSuccessful() && response.getBody() != null) {
                log.info("Successfully fetched {} hospital records.", response.getBody().size());
                return response.getBody();
            } else {
                log.error("Received non-successful status code {} from API.", response.getStatusCode());
                return Collections.emptyList();
            }
        } catch (RestClientException e) {
            log.error("Error fetching hospital data from API: {}", e.getMessage());
            return Collections.emptyList();
        } catch (Exception e) {
             log.error("An unexpected error occurred while fetching hospital data: {}", e.getMessage(), e);
             return Collections.emptyList();
        }
    }

    // *** NEW METHOD to get hospitals filtered by pincode and city ***
    public List<Hospitals> getHospitalsByPincodeAndCity(Integer pincode, String city) {
        if (pincode == null || city == null || city.trim().isEmpty()) {
            return Collections.emptyList();
        }
        log.info("Filtering hospitals for pincode: {} and city: {}", pincode, city);

        String trimmedCity = city.trim().toLowerCase();
        // Fetch the full list (Consider Caching Here in a real application)
        List<Hospitals> allHospitals = getHospitals();

        if (allHospitals.isEmpty()) {
            log.warn("No hospitals found in the full list, cannot filter for pincode {} and city {}", pincode, city);
            return Collections.emptyList();
        }
        
        allHospitals.forEach(hospital -> {
            log.debug("Checking hospital: name={}, city={}, pincode={}", 
                      hospital.getHospitalName(), hospital.getCity(), hospital.getPincode());
        });
        log.debug("Filtering with pincode={} and city='{}'", pincode, trimmedCity);

        // Filter the list
        List<Hospitals> filteredHospitals = allHospitals.stream()
                .filter(hospital -> 
                	hospital.getPincode() != null && 
                	hospital.getPincode().equals(pincode) && 
                	hospital.getCity() != null && 
                	hospital.getCity().toLowerCase().contains(trimmedCity))
                .collect(Collectors.toList());

        log.info("Found {} hospitals matching pincode {} and city {}", filteredHospitals.size(), pincode);
        return filteredHospitals;
    }
}