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
	<link rel="stylesheet" href="./css/aboutHeartBeat.css">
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
    <h1>HeartBeat Haven - Blood Donation Bank</h1>

    <div class="intro">
        <p>Welcome to HeartBeat Haven, a state-of-the-art blood donation bank dedicated to saving lives. Our comprehensive management system ensures efficient and safe handling of every step in the blood donation lifecycle.</p>
    </div>

    <section class="components">
        <h2>Key Components</h2>
        <div class="component-grid">
            <div class="component-card">
                <h3> Donor Management System</h3>
                <p>Identify, track, and manage donors. Monitor donor health, donation history, and block unsuitable donors.</p>
            </div>
            <div class="component-card">
                <h3>Blood Grouping and Screening</h3>
                <p>Features include blood grouping adhering to standardized rules.</p>
            </div>
            <div class="component-card">
                <h3>Centralized Blood Inventory Management</h3>
                <p>Maintain accurate stock levels with our centralized inventory system.</p>
            </div>
            <div class="component-card">
                <h3>Bio-Medical Waste Management</h3>
                <p>Ensure safe disposal of discarded blood and other waste generated during the donation process.</p>
            </div>
            <div class="component-card">
                <h3>Rare Blood Group Donor Registries</h3>
                <p>Create and maintain registries of rare blood group donors and encourage regular repeat donations.</p>
            </div>
            <div class="component-card">
                <h3>Alert and Notification System</h3>
                <p>Stay informed with alerts and notifications for critical updates, stock levels, and emergencies.</p>
            </div>
        </div>
    </section>
</div>

<div class="copyright-bar">
    <p>&copy; 2025 Heartbeat Haven. All rights reserved.</p>
</div>

</body>
</html>
