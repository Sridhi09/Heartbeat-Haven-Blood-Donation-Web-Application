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
		<link rel="stylesheet" href="./css/login.css">
		
		<script>
	        function validateEmail() {
	            const email = document.getElementById("email").value;
	            const errorElement = document.getElementById("emailError");
	
	            // Clear previous errors
	            errorElement.innerHTML = "";
	            if(!email) {
	            	errorElement.innerHTML += "Email is required";
	            	return false;
	            }
	
	            // Email validation (regex for basic email format)
	            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
	            if (!emailRegex.test(email)) {
	                errorElement.innerHTML += "Invalid email format.";
	                return false;
	            }
	
	            return true; // If all validations pass
	        }
	        
	        function refreshCaptcha() {
                document.getElementById('captchaImage').src = './captcha.jpg?' + Math.random();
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
	
			<!-- Background -->
			<div class="background"></div>
	
			<!-- Login Box -->
			<div class="login-box">
				<button class="close-btn" onclick="hideLogin()">×</button>
				<h2>Login</h2>
				
				 <c:if test="${not empty errorMessage}">
			        <p style="color: red;">${errorMessage}</p>
			    </c:if>
				<form action="./login" method="post" >
					<div class="input-container">
						<input type="email" id="email" name="email" required onblur="validateEmail()">
						 <label>Email</label>
        				<div id="emailError" style="color: #de3d3d;"></div>
					</div>
					<div class="input-container">
						<input type="password" id="password" name="password" required>
						<label>Password</label>
					</div>
					<div class="captcha">    
                            <img class="captchaImage" src="./captcha.jpg" alt="Captcha Image">
                            <a class="refreshCaptcha" href="./login" onclick="refreshCaptcha(); return false;" title="Refresh Captcha">
                                &#x21bb;
                            </a>
                        </div>
                    <div class="input-container">
                        <input type="text" id="captchaInput" name="captchaInput" required >
                        <label >Enter Captcha</label>
                    </div>
					<button type="submit" class="login-btn button-click">Login</button>
					<p>
						Don't have an account? <a href="/blood-donation/register">Register</a>
					</p>
				</form>
			</div>
		</div>
		
		<div class="copyright-bar">
			<p>&copy; 2025 Heartbeat Heaven. Saving lives, one donation at a time.</p>
		</div>
	
		<script>
	    function hideLogin() {
	      window.location.href="/blood-donation/home";
	    }
	  </script>
	</body>
</html>
