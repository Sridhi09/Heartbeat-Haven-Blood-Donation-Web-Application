<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page import="java.net.URLEncoder" %>
   
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HeartBeat Haven</title>
    <link rel="icon" href="./images/home.webp">
    <link rel="stylesheet" href="./css/request.css">
    
    	<script>
	        function validateForm() {
	            const mobile = document.getElementById("mobile").value;
	            const aadhaar = document.getElementById("aadhaar").value;
	            const otp = document.getElementById("otp").value;
	            const errorElement = document.getElementById("error");
	
	            // Clear previous errors
	            errorElement.innerHTML = "";
	            
	            if(mobile.length<10) {
	                errorElement.innerHTML += "<p>Please enter 10 digit mobile number.</p>";
	                return false;
	            }
	            
	            if(aadhaar.length<12) {
	                errorElement.innerHTML += "<p>Please enter 12 digit aadhaar number.</p>";
	                return false;
	            }

	            if (otp.length !== 6) {
	                errorElement.innerHTML += "<p>Please enter the 6-digit OTP sent to your email.</p>";
	                return false;
	            }
	            
	            return true; // If all validations pass
	        }
	        

	    	window.onload = function() {
	    	    const pin = localStorage.getItem("pin");
	    	    const bloodGroup = localStorage.getItem("bloodGroup");
	    	    if (pin) {
	    	        document.getElementById("pin").value = pin;
	    	    } else {
	    	        console.error("Pin not found");
	    	    }
	    	    if (bloodGroup) {
	    	        document.getElementById("bloodGroup").value = bloodGroup;
	    	    } else {
	    	        console.error("Blood Group not found");
	    	    }
	    	}
	    	
	    </script>
    
</head>
<body>
    <div class="form-container">
    <div class="request-box">
    	<button class="close-btn" onclick="location.href='/blood-donation/blood-availability'">×</button>
        <h1>Blood Requisition Form</h1>
        <div class="error">
			<c:if test="${not empty errorMessage}">
				<p style="color: red;">${errorMessage}</p>
			</c:if>

			<div id="error" style="color: red;"></div>
		</div>
        <form id="request-form" action="${pageContext.request.contextPath}/saveRequest" method="post" onsubmit="return validateForm()">
            <div class="form-group">
                <label for="name">Name</label>
                <input type="text" id="name" name="name" placeholder="Enter your name" required>
            </div>
            <div class="form-group">
                <label for="mobile">Mobile Number</label>
                <input type="number" id="mobile" name="mobileNumber" placeholder="Enter your mobile number" required
                	oninput="if(this.value.length>10) this.value = this.value.slice(0,10);">
            </div>
            <div class="form-group">
				<label for="email">Email</label> 
				<input type="email" id="email" name="email" maxlength="40" placeholder="Enter Email" required>
			</div>
            <div class="form-group">
                <label for="aadhaar">Aadhaar Number</label>
                <input type="number" id="aadhaar" name="aadhaarNo" placeholder="Enter aadhaar number" required
                	oninput="if(this.value.length>12) this.value = this.value.slice(0,12);">
            </div>
            <div class="form-group">
                <label for="bloodGroup">Blood Group</label>
				<input type="text" id="bloodGroup" name="bloodGroup" placeholder="Select your blood group" readonly required>
            </div>
            
            <input type="hidden" id="pin" name="pin" value="" />
            
            <c:if test="${empty otpSent}">
            	<button type="submit" class="submit-button button-click">Send OTP</button>
            </c:if>
            
            <c:if test="${not empty otpSent}">
                <p style="text-align: center;">An OTP has been sent to <strong>${email}</strong>. Please enter it below:</p>
                <div class="form-group">
               		<label for="otp">Enter OTP:</label>
               		<input type="text" id="otp" name="otp" placeholder="Enter 6-digit OTP" required maxlength="6" pattern="\d{6}" title="Enter the 6-digit OTP received via email.">
            	</div>
               	<button type="submit" class="submit-btn">Submit</button>
               	<p class="back">Didn't receive OTP? <a href="./register">Register again</a> to get a new one.</p> 
            </c:if>
           
            
        </form>
        </div>
    </div>
</body>
</html>
