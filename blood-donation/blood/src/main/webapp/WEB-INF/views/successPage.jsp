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
		<link rel="stylesheet" href="./css/successPage.css">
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

			<h1>Congratulations!</h1><br>
			<p>We’re delighted to confirm your <strong>${actionType}</strong>. Thank you for your valuable contribution and trust in our services!</p>
			<p><strong>Your Unique ID:</strong> <span style="color: blue; font-weight: bold;">${bookingId}</span></p>
			<p>
			    <c:choose>
			        <c:when test="${actionType == 'blood donation registration'}">
			            Please visit your nearest health center at your earliest convenience. Present this Unique ID to the concerned authority for a smooth and hassle-free donation process.
			        </c:when>
			        <c:when test="${actionType == 'blood requisition request'}">
			            Please visit your nearest health center at your earliest convenience. Present this Unique ID to the concerned authority to proceed smoothly with your blood requisition request.
			        </c:when>
			    </c:choose>
			</p>
			<p>We kindly request you to follow all provided instructions and comply with the necessary guidelines to ensure a seamless process. Your cooperation is greatly appreciated.</p>
			<p>Thank you for making a difference. Together, we can save lives!</p>

			<button class="close-btn" onclick="home()">Close</button>
		</div>
		
		<div class="copyright-bar">
			<p>&copy; 2025 Heartbeat Heaven. Saving lives, one donation at a time.</p>
		</div>
		
		<script>
			function home() {
	            localStorage.removeItem("pin");
				location.href='./home'
	        }
		</script>
	
	</body>
</html>
