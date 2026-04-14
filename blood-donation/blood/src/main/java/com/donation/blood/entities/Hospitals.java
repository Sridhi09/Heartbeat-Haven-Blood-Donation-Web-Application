package com.donation.blood.entities;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;

import java.util.Map;

import javax.persistence.*; // Import JPA annotations

@Entity
@Table(name = "hospitals") 
@JsonIgnoreProperties(ignoreUnknown = true) // Keep this for JSON handling
public class Hospitals {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY) // Assuming auto-increment
    private Long id; // Add an ID (usually needed for JPA)

	@Column(name = "Hospital_Name")
    @JsonProperty("Hospital_Name")
    private String hospitalName;

    @Column(name = "Hospital_Category")
    @JsonProperty("Hospital_Category")
    private String category;

    @Column(name = "City")
    @JsonProperty("City")
    private String city;

    @Column(name = "Pincode")
    @JsonProperty("Pincode")
    private Integer pincode;

    @Column(name = "Contact")
    @JsonProperty("Contact")
    private Long contact;

    @Column(name = "Hospital_Email_Id")
    @JsonProperty("Hospital_Email_Id")
    private String email;
    
    @Column(name = "Address")
    @JsonProperty("Address")
    private String address;
    
    @Column(name = "count")
    @Transient
    private Map<String, Integer> bloodGroupUnits;

    // --- Getters and Setters ---
    // Generate getters and setters for all fields

    public Map<String, Integer> getBloodGroupUnits() {
		return bloodGroupUnits;
	}
    
	public void setBloodGroupUnits(Map<String, Integer> bloodGroupUnits) {
		this.bloodGroupUnits = bloodGroupUnits;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	
    public String getHospitalName() {
        return hospitalName;
    }

    public void setHospitalName(String hospitalName) {
        this.hospitalName = hospitalName;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public Integer getPincode() {
        return pincode;
    }

    public void setPincode(Integer pincode) {
        this.pincode = pincode;
    }

    public Long getContact() {
        return contact;
    }

    public void setContact(Long contact) {
        this.contact = contact;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

}