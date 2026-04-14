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
		<link rel="stylesheet" href="./css/support.css">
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
	
		<main>
			<h2>Welcome to HeartBeat Heaven</h2>
			<p>Your contribution can save lives. Join us in our mission to
				ensure blood availability for those in need.</p>
	
			<div class="cta">
				<button onclick="window.location.href='/blood-donation/donor'">Donate Now</button>
			</div>
	
			<section class="info" id="donate">
				<h3>Why Donate Blood?</h3>
				<p>Every 2 seconds, someone in need requires blood. By donating,
					you can save up to three lives.</p>
	
				<h3>How to Get Involved</h3>
				<p>Register as a donor, spread the word, or support us by
					organizing a blood drive in your community.</p>
	
				<h3>Contact Us</h3>
				<p>
					Email: <a href="mailto:info@heartbeatheaven.org">info@heartbeatheaven.org</a>
				</p>
				<p>Phone: +123-456-7890</p>
			</section>
		</main>
	
		<div class="copyright-bar">
			<p>&copy; 2025 Heartbeat Heaven. Saving lives, one donation at a time.</p>
		</div>
	</body>
</html>
