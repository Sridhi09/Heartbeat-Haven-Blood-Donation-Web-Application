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
		<link rel="stylesheet"
			href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css"
			integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg=="
			crossorigin="anonymous" referrerpolicy="no-referrer" />
		<link rel="stylesheet" 
			href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&family=Playfair+Display:wght@700&display=swap">
		<link rel="stylesheet" href="./css/needBlood.css">
		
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
		
		<div class="login-container">
			<div class="needblood-box">
				<button class="close-btn" onclick="hideButton()">×</button>
				<h2>NEED BLOOD??</h2>
				<c:if test="${not empty errorMessage}">
			        <p style="color: red;">${errorMessage}</p>
			    </c:if>
				<form action="${pageContext.request.contextPath}/checkBloodAvailability" method="get">
					<div class="form-group">
					<label for="pin">Pin Code</label>
					<input type="number" id="pin" name="pin" placeholder="Pin Code" 
					oninput="if(this.value.length > 6) this.value = this.value.slice(0,6);"
					required>
					</div> 
					<div class="form-group">
						<label for="bloodGroup">Blood Group</label>
					<select class="blood-type" id="bloodGroup" name="bloodGroup">
						<option>A+</option>
						<option>A-</option>
						<option>B+</option>
						<option>B-</option>
						<option>O+</option>
						<option>O-</option>
						<option>AB+</option>
						<option>AB-</option>
					</select>
					</div>
					<button type="submit" class="search button-click">Search</button>
				</form>
	
				<script>
		            function hideButton() {
		                window.location.href="/blood-donation/home";
		            }
		        </script>
			</div>
		</div>
		
		<div class="copyright-bar">
			<p>&copy; 2025 Heartbeat Heaven. Saving lives, one donation at a time.</p>
		</div>
	
	
	</body>
</html>
