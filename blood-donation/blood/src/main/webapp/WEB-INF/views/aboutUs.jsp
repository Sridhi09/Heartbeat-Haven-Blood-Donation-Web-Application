<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page import="java.net.URLEncoder" %>
	
<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0">
		<title>HeartBeat Heaven</title>
		<link rel="icon" href="./images/home.webp">
		<link rel="stylesheet"
			href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css"
			integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg=="
			crossorigin="anonymous" referrerpolicy="no-referrer" />
		<link rel="stylesheet" 
			href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&family=Playfair+Display:wght@700&display=swap">
		<link rel="stylesheet" href="./css/aboutUs.css">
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
			<h1 onclick="location.href='./home'">HeartBeat Heaven</h1>
			<p class="tagline">Connecting Lives Through Blood Donation</p>
			<section id="about" class="about-section content-section">
				<h2>About Us</h2>
				<p>Welcome to Heartbeat Heaven, where we revolutionize the blood
					donation process with technology and care. Our platform connects
					donors with recipients, ensuring every drop of blood saves a life.</p>
			</section>
	
			<section id="mission" class="mission content-section">
				<h2>Our Mission</h2>
				<p>At Heartbeat Heaven, our mission is to create a seamless
					network that fosters generosity and ensures that no one faces a
					shortage of blood in their time of need.</p>
			</section>
	
			<section id="vision" class="vision content-section">
				<h2>Our Vision</h2>
				<p>We aim for a future where communities come together to provide
					timely, life-saving blood donations, supported by innovative
					solutions and a spirit of compassion.</p>
			</section>
	
			<section class="developers content-section">
				<h2>Developers</h2>
				<ul class="developer-list">
					<li>Anshika Bakshi</li>
					<li>Sridhi Sinha</li>
					<li>Abhishek Singh</li>
					<li>Ashu Kumar Singh</li>
				</ul>
			</section>
		</div>
	
		<div class="copyright-bar">
			<p>&copy; 2025 Heartbeat Heaven. All Rights Reserved.</p>
		</div>
	
	</body>
</html>
