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
		<link rel="stylesheet" href="./css/contact.css">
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
		<div class="container form-container">
		<h1 onclick="location.href='./home'">Contact Us</h1>
			<h2>We'd love to hear from you!</h2>
			<form action="#" method="POST">
			<div class="form-group">
				<label for="name">Your Name</label>
				<input type="text" id="name" name="name" placeholder="Enter your full name" required> 
			</div>
			<div class="form-group">
				<label for="email">Your Email</label>
				<input type="email" id="email" name="email" placeholder="Enter your email address" required>
			</div>
			<div class="form-group">
				<label for="phone">Your Phone Number</label>
				<input type="tel" id="phone" name="phone" placeholder="Enter your phone number"	required>
			</div>
			<div class="form-group">
				<label for="message">Your Message</label>
				<textarea id="message" name="message" rows="5" placeholder="How can we assist you?" required></textarea>
			</div>
			
				<button class="submit" type="submit">Submit</button>
			</form>
	
			<div class="contact-info">
				<h3>Reach Out Directly:</h3>
				<p>
					<strong>Email:</strong> info@heartbeatheaven.org
				</p>
				<p>
					<strong>Phone:</strong> +123-456-7890
				</p>
	
			</div>
		</div>
		
		<div class="copyright-bar">
				<p>&copy; 2025 Heartbeat Haven. All rights reserved.</p>
			</div>
	</body>
</html>
