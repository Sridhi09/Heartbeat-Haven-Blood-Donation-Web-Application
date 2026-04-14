<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.net.URLEncoder" %>

<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0">
		<title>HeartBeat Haven</title>
		<link rel="icon" href="./images/home.webp">
		<link rel="stylesheet"
			href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css"
			integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg=="
			crossorigin="anonymous" referrerpolicy="no-referrer" />
		<link rel="stylesheet" 
			href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&family=Playfair+Display:wght@700&display=swap">
		<link rel="stylesheet" href="./css/register.css">
		
		<script>
	        function validateForm() {
	            const username = document.getElementById("username").value;
	            const email = document.getElementById("email").value;
	            const password = document.getElementById("password").value;
	            const errorElement = document.getElementById("error");
	
	            // Clear previous errors
	            errorElement.innerHTML = "";
	
	            // Username validation
	            if (username.length < 3 || username.length > 20) {
	                errorElement.innerHTML += "<p>Username must be between 3 and 20 characters.</p>";
	                return false;
	            }
	
	            // Email validation (regex for basic email format)
	            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
	            if (!emailRegex.test(email)) {
	                errorElement.innerHTML += "<p>Invalid email format.</p>";
	                return false;
	            }
	
	            // Password validation
	            if (password.length < 8 || password.length > 16) {
	                errorElement.innerHTML += "<p>Password must be between 8 and 16 characters.</p>";
	                return false;
	            }
	            if (!/[A-Z]/.test(password) || !/[a-z]/.test(password) || !/[0-9]/.test(password)) {
	                errorElement.innerHTML += "<p>Password must contain uppercase, lowercase, and a number.</p>";
	                return false;
	            }
	
	            return true; // If all validations pass
	        }

	    </script>
	</head>
	<body>
		<header class="navbar">
			<div class="nav-content">
				<a href="./blood-donation/home" class="header-logo">
					HeartBeat Haven
				</a>
						
				<nav class="main-nav">
					<ul>
						<li><a href="/blood-donation/home">HOME</a></li>
						<li><a href="/blood-donation/needBlood">NEED BLOOD</a></li>
						<li><a href="/blood-donation/donor">DONATE BLOOD</a></li>
						<li><a href="/blood-donation/about-us">ABOUT US</a></li>
						<li><a href="/blood-donation/contact-us">CONTACT</a></li>
						<li><a href="/blood-donation/support">SUPPORT</a></li>
						<li class="nav-signin-item">
							<a href="/blood-donation/loginOrLogout">
								<span>HELLO</span>										
								<p class="nav-second">${username}</p>
							</a>
						</li>
					</ul>
				</nav>
			</div>
		</header>
		<div class="container">
			<div class=background"></div>
			<div class="register-box">
				<h1>Register User</h1>
				<c:if test="${not empty errorMessage}">
			        <p style="color: red;">${errorMessage}</p>
			    </c:if>
			    
			    <!-- Validation Errors -->
    			<div id="error" style="color: red;"></div>
    			
    			<c:if test="${empty otpSent}">
					<form  id="registrationForm" method="post" onsubmit="return validateForm()">
						<div class="form-group">
							<button class="close-btn" onclick="hideRegister()">×</button>
							<label for="username">Username:</label>
							<input type="text" id="username" name="username" placeholder="Enter your username" required>
						</div>
						<div class="form-group">
							<label for="email">Email:</label>
							<input type="email" id="email" name="email" placeholder="Enter your email" required>
						</div>
						<div class="form-group">
							<label for="password">Password:</label>
							<input type="password" id="password" name="password" placeholder="Enter your password" required>
						</div>
						<div class="form-group">
							<label for="confirmPassword">Confirm Password:</label>
							<input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm your password" required>
						</div>
					
						<button type="submit" class="submit-button button-click">Register</button>
						<p class="back"> Already have an account? <a href="/blood-donation/login">Login</a></p>
					</form>
				</c:if>
					
					<c:if test="${not empty otpSent}">
                 		<p style="text-align: center;">An OTP has been sent to <strong>${email}</strong>. Please enter it below:</p>
                 		<form action="./verify-on-register" id="otpForm" method="post">
                    		<input type="hidden" name="email" value="${email}" /> <%-- Hidden field to send email with OTP --%>
                    		<div class="form-group">
                        		<label for="otp">Enter OTP:</label>
                        		<input type="text" id="otp" name="otp" placeholder="Enter 6-digit OTP" required maxlength="6" pattern="\d{6}" title="Enter the 6-digit OTP received via email.">
                    		</div>
                    		<button type="submit" class="submit-button button-click">Verify OTP</button>
                     		<p class="back">Didn't receive OTP? <a href="./register">Register again</a> to get a new one.</p> 
                 		</form>
            		</c:if>
					
				
			</div>
	
			<script>
			      var password = document.getElementById("password"),
			      confirmPassword = document.getElementById("confirmPassword");
			
			      function validatePassword(){
			        if(password.value != confirmPassword.value) {
			          confirmPassword.setCustomValidity("Password Didn't Match");
			        } else {
			          confirmPassword.setCustomValidity('');
			        }
			      }
			
			      password.onchange = validatePassword;
			      confirmPassword.onkeyup = validatePassword;
			
			      function hideRegister() {
			        window.location.href="/blood-donation/login";
			      }
		    </script>
	
		</div>
		
		<div class="copyright-bar">
			<p>&copy; 2025 Heartbeat Heaven. Saving lives, one donation at a time.</p>
		</div>
	</body>
</html>
