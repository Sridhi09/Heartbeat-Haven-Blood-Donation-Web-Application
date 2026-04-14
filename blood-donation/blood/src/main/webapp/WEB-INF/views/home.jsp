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
		<link rel="stylesheet" href="./css/home.css">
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
	
				
				
		<section class="hero-section hero-top">
			<div class="hero-overlay"></div>
			<div class="hero-content">
				<h1>Discover <span class="highlight">Life-Saving</span> Opportunities</h1>
				<div class="search-form">
					<input placeholder="Select City" class="select-input">
					<button class="search-btn">
						<i class="fa-solid fa-magnifying-glass-location"></i>
					</button>
				</div>
             </div>
		</section>

		<section class="hero-section hero-bottom">
			<div class="hero-overlay"></div>
			<div class="animated-icon">
				<img src="./images/blood-drop.png" alt="Blood Drop Icon">
			</div>
			<div class="hero-content">
				<h2>Best Ways to <span class="highlight">Contribute</span> and Experience</h2>
				<button class="subscribe-btn" onclick="location.href='/blood-donation/donor'">
					DONATE NOW <i class="fas fa-arrow-right"></i>
				</button>
			</div>
		</section>

		<section class="card-section">
			<div class="section-header">
				<h2 class="section-title">Essential Blood Information & Calls to Action</h2>
				<div class="navigation-arrows">
					<button class="arrow-left"><i class="fas fa-arrow-left"></i></button>
					<button class="arrow-right"><i class="fas fa-arrow-right"></i></button>
				</div>
			</div>
			<div class="cards-container">
				<div class="card" onclick="location.href='/blood-donation/needBlood'">
					<img src="./images/need-blood.jpg" alt="Need Blood">
					<div class="card-body">
						<h3><i class="fas fa-hand-holding-heart"></i> Urgent Blood Request</h3>
						<p>Find available blood nearby quickly.</p>
						<div class="card-meta">
							<span>Click to Search</span>
						</div>
					</div>
				</div>

				<div class="card" onclick="location.href='/blood-donation/donor'">
					<img src="./images/donate-blood.png" alt="Donate Blood">
					<div class="card-body">
						<h3><i class="fas fa-tint"></i> Become a Donor Today</h3>
						<p>Your donation can save lives.</p>
						<div class="card-meta">
							<span>Register or Login</span>
						</div>
					</div>
				</div>

				<div class="card">
					<img src="./images/fact.jpg" alt="Blood Fact Image">
					<div class="card-body">
						<h3><i class="fas fa-info-circle"></i> Understand Blood Donation Facts</h3>
						<p>Learn vital statistics and benefits of donating.</p>
						<div class="card-meta">
							<span>Know More</span>
						</div>
					</div>	
				</div>	

				<div class="card">
					<img src="./images/compat.jpg" alt="Blood Compatibility Chart">
					<div class="card-body">
						<h3><i class="fas fa-chart-bar"></i> Blood Type Compatibility Guide</h3>
						<p>Find out who can donate to whom with our chart.</p>
						<div class="card-meta">
							<span>View Chart</span>
						</div>
					</div>
				</div>

				<div class="card" onclick="location.href='/blood-donation/about-blood-donation'">
					<img src="./images/about.png" alt="About Blood Donation">
					<div class="card-body">
						<h3><i class="fas fa-book-open"></i> About Blood Donation</h3>
						<p>Everything you need to know about the process.</p>
						<div class="card-meta">
							<span>Read Guide</span>
						</div>
					</div>
				</div>

				<div class="card" onclick="location.href='/blood-donation/f-a-q-s'">
					<img src="./images/faq.jpg" alt="FAQs">
					<div class="card-body">
						<h3><i class="fas fa-question-circle"></i> Frequently Asked Questions</h3>
						<p>Get answers to common queries about donating.</p>
						<div class="card-meta">
							<span>View FAQs</span>
						</div>
					</div>
				</div>

			</div>
		</section>

		<footer class="site-footer">
			<div class="footer-content">
				<div class="footer-column">
					<h3>LOOKING FOR BLOOD</h3>
					<ul>
						<li><a href="/blood-donation/needBlood">Blood availability</a></li>
					</ul>
				</div>
	
				<div class="footer-column">
					<h3>WANT TO DONATE BLOOD</h3>
					<ul>
						<li><a href="/blood-donation/login">Donor Login</a></li>
						<li><a href="/blood-donation/about-blood-donation">About Blood Donation</a></li>
					</ul>
				</div>
	
				<div class="footer-column">
					<h3>ABOUT US</h3>
					<ul>
						<li><a href="/blood-donation/about-heartbeat-haven">About HeartBeat Haven</a></li>
						<li><a href="/blood-donation/contact-us">Contact Us</a></li>
						<li><a href="/blood-donation/f-a-q-s">HeartBeat Haven FAQ's</a></li>
					</ul>
				</div>
			</div>
		
			<div class="copyright-bar">
				<p>&copy; 2025 HeartBeat Haven. All rights reserved.</p>
			</div>
		</footer>	
		
		<script>
			// Basic JavaScript for horizontal scroll arrows
			document.addEventListener('DOMContentLoaded', function() {
				const cardsContainer = document.querySelector('.cards-container');
				const arrowLeft = document.querySelector('.arrow-left');
				const arrowRight = document.querySelector('.arrow-right');

				if (cardsContainer && arrowLeft && arrowRight) {
					arrowRight.addEventListener('click', () => {
						cardsContainer.scrollBy({
							left: cardsContainer.offsetWidth * 0.8, // Scroll 80% of container width
							behavior: 'smooth'
						});
					});

					arrowLeft.addEventListener('click', () => {
						cardsContainer.scrollBy({
							left: -cardsContainer.offsetWidth * 0.8, // Scroll 80% of container width
							behavior: 'smooth'
						});
					});
				}
			});
		</script>
		
	</body>
</html>