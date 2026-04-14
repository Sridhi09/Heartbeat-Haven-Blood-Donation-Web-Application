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
		<link rel="stylesheet" href="./css/eligibility.css">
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
			<h1>Blood Donation Eligibility</h1>
			<p>Any healthy adult, both male and female, can donate blood. Men
				can donate safely once in every three months while women can donate
				every four months.</p>

			<h2>Eligibility Criteria</h2>
			<ul>
				<li><strong>Age:</strong> Donor should be in the age group of 18
					to 65 years.</li>
				<li><strong>Weight:</strong> The donor should not be less than
					45 kilograms.</li>
				<li><strong>Pulse:</strong> Temperature and pulse of the donor
					shall be normal.</li>
				<li><strong>Blood Pressure:</strong> The systolic and diastolic
					blood pressures are within normal limits.</li>
				<li><strong>Child Birth:</strong> Should have delivered 1 year
					ago and stopped lactation.</li>
				<li><strong>Haemoglobin:</strong> Should not be less than 12.5
					grams.</li>
				<li><strong>Malaria:</strong> Should not have been treated for
					malaria in last 3 months or 3 years if residing in endemic areas.</li>
				<li><strong>Immunization & Vaccination:</strong> Should not have
					had shots for certain diseases within the specified period.</li>
				<li><strong>Tattoo/Acupuncture:</strong> Should not have had any
					in last 12 months.</li>
				<li><strong>Scars/Skin Puncture:</strong> Arms and forearms
					should be free from indicative marks.</li>
				<li><strong>Surgery:</strong> Should not have had a tattoo in
					the last 6 months.</li>
				<li><strong>Cancer:</strong> Should not have any forms of
					cancer.</li>
				<li><strong>Infection:</strong> Should not have Hepatitis B, C,
					Tuberculosis, Leprosy, or HIV.</li>
				<li><strong>Heart Disease:</strong> Should not have any heart
					diseases.</li>
				<li><strong>Other Diseases:</strong> Certain diseases may
					disqualify you from donating.</li>
				<li><strong>Dentist:</strong> Allowed depending on the procedure
					and recovery time.</li>
				<li><strong>High Risk Individuals:</strong> Should not have
					certain high-risk behaviors.</li>
				<li><strong>Diabetes:</strong> Eligibility depends on the type
					and control of diabetes.</li>
				<li><strong>Drugs:</strong> Injection drug use disqualifies
					donation.</li>
				<li><strong>Medication:</strong> Certain medications may pose a
					risk.</li>
			</ul>

			<label> <input type="checkbox" id="eligibilityCheckbox">
				I am eligible to donate my blood according to the conditions above.
			</label>

			<div class="buttons">
				<button class="back"
					onclick="window.location.href='/blood-donation/home'">Back</button>
				<button class="next" onclick="submitForm()">Next</button>
			</div>
		</div>
		
		<div class="copyright-bar">
			<p>&copy; 2025 Heartbeat Haven. All rights reserved.</p>
		</div>

		<script>
			function submitForm() {
				const checkbox = document.getElementById('eligibilityCheckbox');
				if (checkbox.checked) {
					//alert('Thank you for confirming your eligibility!');
					window.location.href = "/blood-donation/add-donor";
				} else {
					alert('Please confirm your eligibility by checking the box.');
				}
			}
		</script>
	</body>
</html>
