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
		<link rel="stylesheet" href="./css/aboutDonation.css">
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
			<h1 onclick="location.href='./home'">About Blood Donation</h1>
			<section>
				<h2>Why Donate Blood?</h2>
				<p>Donating blood is a simple, safe, and life-saving act. Every
					donation can help save up to three lives. Blood is needed for
					surgeries, cancer treatments, chronic illnesses, and traumatic
					injuries. The need for blood is constant, and your contribution can
					make a significant difference.</p>
	
				<h2>Who Can Donate?</h2>
				<ul>
					<li>Most healthy individuals aged 17 and older (or 16 with
						parental consent).</li>
					<li>Weigh at least 50 kg (110 lbs).</li>
					<li>Meet basic health and travel requirements.</li>
				</ul>
		
				<h2>How to Prepare?</h2>
				<p>Before donating blood, make sure to:</p>
				<ul>
					<li>Eat a healthy meal.</li>
					<li>Drink plenty of water.</li>
					<li>Bring a government-issued ID.</li>
				</ul>
		
				<h2>Benefits of Donating Blood</h2>
				<ul>
					<li>Helps save lives.</li>
					<li>Improves your cardiovascular health.</li>
					<li>Provides a free health check-up.</li>
					<li>Boosts your sense of well-being by helping others.</li>
				</ul>
			</section>
		</div>
		
		<div class="copyright-bar">
			<p>&copy; 2025 HeartBeat Haven. All rights reserved.</p>
		</div>
	</body>
</html>
