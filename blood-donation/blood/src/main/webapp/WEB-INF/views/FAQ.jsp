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
		<link rel="stylesheet" href="./css/FAQ.css">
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
			<h1>Frequently Asked Questions</h1>
	
			<div class="faq">
				<h2>Who can donate blood?</h2>
				<p>Anyone in good health, aged 18 to 65, and weighing at least 50
					kg can donate blood. However, certain health conditions or
					medications may disqualify you.</p>
			</div>
	
			<div class="faq">
				<h2>How often can I donate blood?</h2>
				<p>You can donate whole blood every 56 days.</p>
			</div>
	
			<div class="faq">
				<h2>Is blood donation safe?</h2>
				<p>Yes, donating blood is safe. All equipment used is sterile and
					disposed of after a single use to prevent any risk of infection.</p>
			</div>
	
			<div class="faq">
				<h2>What should I do before donating blood?</h2>
				<p>Drink plenty of water, eat a healthy meal, and avoid alcohol
					or fatty foods before your donation. Also, get a good night's sleep.</p>
			</div>
	
			<div class="faq">
				<h2>What happens after I donate blood?</h2>
				<p>After donating, you'll be given refreshments to help you
					recover. Avoid strenuous activities for the rest of the day and
					drink plenty of fluids.</p>
			</div>
	
			<div class="faq">
				<h2>How is donated blood used?</h2>
				<p>Donated blood is separated into components like red cells,
					plasma, and platelets. These are used for surgeries, trauma care,
					and treating conditions like anemia and cancer.</p>
			</div>
		</div>
		
		<div class="copyright-bar">
			<p>&copy; 2025 Heartbeat Heaven. Saving lives, one donation at a time.</p>
		</div>
	</body>
</html>
