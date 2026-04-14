package com.donation.blood.entities;

import java.time.LocalDateTime;

import javax.persistence.*;


@Entity
@Table(name = "user")
public class User {
	
	@Id
	@Column(name="id")
    @GeneratedValue(strategy = GenerationType.IDENTITY) // Ensure this is used
    private Long id;

    @Column(name="email")
    private String email;
    
    @Column(name="username")
    private String username;

	@Column(name="password")
    private String password;

	@Column(name="otp")
	private String otp;
	
	@Column(name="otpGeneratedTime")
	private LocalDateTime otpGeneratedTime;
	
	@Column(name="isVerified", columnDefinition = "boolean default false")
	private boolean isVerified = false;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }
    
    public String getUsername() {
    	return username;
    }
    
    public void setUsername(String username) {
    	this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
    
    public String getOtp() {
		return otp;
	}

	public void setOtp(String otp) {
		this.otp = otp;
	}
	
	public LocalDateTime getOtpGeneratedTime() {
		return otpGeneratedTime;
	}

	public void setOtpGeneratedTime(LocalDateTime otpGeneratedTime) {
		this.otpGeneratedTime = otpGeneratedTime;
	}
	public boolean isVerified() {
		return isVerified;
	}

	public void setVerified(boolean isVerified) {
		this.isVerified = isVerified;
	}

}
