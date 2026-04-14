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
<link rel="stylesheet" href="./css/result.css">

<script>

	function filterByCity() {
		const selectedCity = document.getElementById("city").value;
		const currentPin = "${pin}";
		const currentBloodGroup = document.getElementById("bloodGroup").value; 
		
		const url = `/blood-donation/checkBloodAvailability?pin=` + currentPin + `&bloodGroup=` + encodeURIComponent(currentBloodGroup) + `&city=` + encodeURIComponent(selectedCity); // Add the selected city
		window.location.href = url;
	}
	
	document.addEventListener('DOMContentLoaded', function() {
        const selectedCityFromModel = "${selectedCity}"; // Get the city from the model
        if (selectedCityFromModel && selectedCityFromModel !== "null") {
            document.getElementById("city").value = selectedCityFromModel;
        }
    });
</script>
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
		<h1>Available Blood Banks for Blood Group : ${bloodGroup}</h1>
		<br><br>
		<!-- Filters -->
		<div class="filters">
			<label for="city">City : </label> <select id="city" name="city"
				onchange="return filterByCity()">
				<option value="">All Cities</option>
				<c:forEach var="city" items="${cities}">
					<option value="${city}">${city}</option>
				</c:forEach>
			</select> <label for="bloodGroup">Blood Group: </label> 
			<select
				id="bloodGroup" name="bloodGroup" style="background-color: #ffffff; color: #000000; border: 1px solid -internal-auto-base"
				disabled>

				<option value="A+"
					<c:if test="${'A+' == bloodGroup}">selected</c:if>>A+</option>
				<option value="B+"
					<c:if test="${'B+' == bloodGroup}">selected</c:if>>B+</option>
				<option value="O+"
					<c:if test="${'O+' == bloodGroup}">selected</c:if>>O+</option>
				<option value="AB+"
					<c:if test="${'AB+' == bloodGroup}">selected</c:if>>AB+</option>
				<option value="A-"
					<c:if test="${'A-' == bloodGroup}">selected</c:if>>A-</option>
				<option value="B-"
					<c:if test="${'B-' == bloodGroup}">selected</c:if>>B-</option>
				<option value="O-"
					<c:if test="${'O-' == bloodGroup}">selected</c:if>>O-</option>
				<option value="AB-"
					<c:if test="${'AB-' == bloodGroup}">selected</c:if>>AB-</option>
			</select>
		</div>
		<br>
		
		
    	<table border="1" id="recordsTable">
			<thead>
				<tr>
					<th>Hospital Name</th>
					<th>Address</th>
					<th>Contact</th>
					<th>Email</th>
					<th>Units</th>
					<th>Action</th>
				</tr>
			</thead>
			<c:if test="${not empty hospitalList}">
				<tbody>
					<c:forEach var="hospital" items="${hospitalList}">
						<tr>
							<td>${hospital[0]}</td>
							<td>${hospital[1]}</td>
							<td>${hospital[2]}</td>
							<td>${hospital[3]}</td>
							<td>
                    			<div class="blood-units">
								  <c:forEach var="bloodCount" items="${groupCounts}">
								    <c:if test="${bloodCount[0] == hospital[0]}">
								      <div class="blood-entry">
								        ${bloodCount[2]}
								      </div>
								    </c:if>
								  </c:forEach>
								</div>
                			</td>
							<td style="display: flex; gap: 5px;">
                                <!-- <button class="close-btn" onclick="openBookPage('${hospital[0]}')">Book</button> -->
                                <button class="close-btn" onclick="viewOnMap('${hospital[0]}')">Locate</button>
                            </td>
						</tr>
					</c:forEach>
					
				</tbody>
			</c:if>
			
			<c:if test="${empty hospitalList}">
    			<p>No hospitals have blood units available found for the selected blood group and location.</p>
			</c:if>
		</table>
		<div class="btn-center">
			<button class="close-btn" onclick="location.href='./needBlood'">Close</button>
		</div>
	</div>
	
	<div class="copyright-bar">
			<p>&copy; 2025 Heartbeat Heaven. Saving lives, one donation at a time.</p>
		</div>
	
	<script>
		function openBookPage(hospitalName) {
			localStorage.setItem("hospitalName", hospitalName);
			localStorage.setItem("pin", ${pin});
			localStorage.setItem("bloodGroup", document.getElementById("bloodGroup").value);
			location.href='./request';
		}
		
		function viewOnMap(hospitalName) {
	        const encodedAddress = encodeURIComponent(hospitalName);
	        // Construct the Google Maps URL
	        const mapUrl = "https://www.google.com/maps/search/?api=1&query=$" + encodedAddress;
	        // Open in a new tab
	        window.open(mapUrl, '_blank');
	    }
	</script>
</body>
</html>
