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
<link rel="stylesheet" href="./css/newDonor.css">

		<script>
	        function validateForm() {
	            const mobile = document.getElementById("mobile").value;
	            const aadhaar = document.getElementById("aadhaar").value;
	            const pin = document.getElementById("pin").value;
	            
	            const errorElement = document.getElementById("error");
	
	            // Clear previous errors
	            errorElement.innerHTML = "";
	            
	            if(mobile.length<10) {
	                errorElement.innerHTML += "<p>Please enter 10 digit mobile number.</p>";
	                return false;
	            }
	            
	            if(aadhaar.length<12) {
	                errorElement.innerHTML += "<p>Please enter 12 digit aadhaar number.</p>";
	                return false;
	            }
	            
	            if(pin.length<6) {
	                errorElement.innerHTML += "<p>Please enter 6 digit pincode.</p>";
	                return false;
	            }
	
	            return true; // If all validations pass
	        }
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
		<header>
			<h1>ADD NEW DONOR</h1>
		</header>
		<div class="error">
			<c:if test="${not empty errorMessage}">
				<p style="color: red;">${errorMessage}</p>
			</c:if>

			<div id="error" style="color: red;"></div>
		</div>
		<%@ page import="java.time.LocalDate"%>
		<%
		String today = LocalDate.now().minusYears(18).toString();
		String yesterday = LocalDate.now().minusYears(65).toString();
		%>
		<form class="donor-form" id="donorForm"
			action="${pageContext.request.contextPath}/addDonor" method="post"
			onsubmit="return validateForm()">
			<div class="form-group">
				<label for="name">Full Name</label> <input type="text"
					maxlength="40" id="name" name="name" placeholder="Enter Full Name"
					required>
			</div>
			<div class="form-group">
				<label for="dob">Date of Birth</label> <input type="date" id="dob"
					name="dob" min="<%=yesterday%>" max="<%=today%>" required>
			</div>
			<div class="form-group">
				<label for="mobile">Mobile No</label> <input type="number"
					oninput="if(this.value.length>10) this.value = this.value.slice(0,10);"
					pattern="\d{10}" title="Please enter 10 digit mobile number"
					id="mobile" name="mobileNumber" placeholder="Enter Mobile Number"
					required>
			</div>
			<div class="form-group">
				<label for="gender">Gender</label> <select id="gender" name="gender"
					style="width: 94%;" required>
					<option value="Male">Male</option>
					<option value="Female">Female</option>
					<option value="Other">Other</option>
				</select>
			</div>
			<div class="form-group">
				<label for="email">Email</label> <input type="email" id="email"
					name="email" maxlength="40" placeholder="Enter Email" required>
			</div>
			<div class="form-group">
				<label for="aadhaar">Aadhaar Number</label> <input type="number"
					name="aadhaarNo"
					oninput="if(this.value.length>12) this.value = this.value.slice(0,12);"
					title="Please enter 12 digit aadhaar number" id="aadhaar"
					placeholder="Enter Aadhaar Number" required>
			</div>
			<div class="form-group">
				<label for="blood-group">Blood Group</label> <select
					name="bloodGroup" id="blood-group" style="width: 94%;" required>
					<option value="O+">O+</option>
					<option value="O-">O-</option>
					<option value="A+">A+</option>
					<option value="A-">A-</option>
					<option value="B+">B+</option>
					<option value="B-">B-</option>
					<option value="AB+">AB+</option>
					<option value="AB-">AB-</option>
				</select>
			</div>

			<div class="form-group">
				<label for="pin">Pin Code</label> <input type="number" id="pin"
					name="pin"
					oninput="if(this.value.length > 6) this.value = this.value.slice(0,6);"
					placeholder="Enter Pin Code" required>
			</div>
			<div class="form-group">
				<label for="city">City</label> <select id="city" name="city" required style="width: 94%;" disabled>
					<option value="">Enter a valid PIN code</option>
				</select>
			</div>
			
			<div class="form-group">
                <label for="hospital">Nearest Hospital</label>
                <select id="hospital" name="hospitalName" disabled>
                    <option value="" selected>Select City first</option>
                </select>
                <small id="hospital-loading-message" style="color: #555; display: none;">Loading hospitals</small>
            </div>

			<div class="form-buttons">
				<button type="submit">Submit</button>
				<button type="reset">Reset</button>
				<button type="button" onclick="location.href='/blood-donation/home'">Close</button>
			</div>
			
		</form>
		<div class="footer">
			<p>GIVE BLOOD - SAVE LIFE!</p>
		</div>
	</div>

	<div class="copyright-bar">
		<p>&copy; 2025 Heartbeat Heaven. Saving lives, one donation at a time.</p>
		</div>
		
	<script>
		    document.getElementById("pin").addEventListener("keyup", function () {
		        const pin = this.value;
	
		        if (pin.length === 6) { // Trigger API call when PIN code has 6 digits
		            fetch(`/blood-donation/postal-api?pin=`+pin)
		                .then(response => response.json())
		                .then(data => {
		                    const citySelect = document.getElementById("city");
		                    
		                    // Clear any previous options in the city dropdown
		                    citySelect.innerHTML = "";
	
		                    if (data.cities && data.cities.length > 0) {
		                        // Populate dropdown with city options
		                        data.cities.forEach(city => {
		                            const option = document.createElement("option");
		                            option.value = city;
		                            option.textContent = city;
		                            citySelect.appendChild(option);
		                        });
	
		                        citySelect.disabled = false; // Enable the dropdown
		                    } else {
		                        // If no cities are found, show a placeholder option
		                        const option = document.createElement("option");
		                        option.value = "";
		                        option.textContent = "No cities found for this PIN";
		                        citySelect.appendChild(option);
		                        citySelect.disabled = true; // Disable the dropdown
		                    }
		                })
		                .catch(error => {
		                    console.error("Error fetching city details:", error);
		                    alert("Failed to fetch city details. Please try again.");
		                });
		        } else {
		            const citySelect = document.getElementById("city");
		            citySelect.innerHTML = ""; // Clear dropdown
		            const option = document.createElement("option");
		            option.value = "";
		            option.textContent = "Enter a valid PIN code";
		            citySelect.appendChild(option);
		            citySelect.disabled = true; // Disable the dropdown
		        }
		    });
		    
		    //hospital
		    document.addEventListener('DOMContentLoaded', function() {
            const pincodeInput = document.getElementById('pin');
            const cityInput = document.getElementById('city'); // Get city input
            const hospitalDropdown = document.getElementById('hospital');
            const hospitalLoadingMessage = document.getElementById('hospital-loading-message');

            
            function checkAndFetchHospitals() {
                const pincode = pincodeInput.value.trim();
                const city = cityInput.value.trim();

                console.log("PIN entered:", pincode, "City entered:", city);
                // Reset and disable dropdown if conditions not met
                if (!(pincode.length === 6 && /^\d{6}$/.test(pincode) && city.length > 0)) {
                    hospitalDropdown.innerHTML = '<option value="" selected>Enter Valid Pincode and City</option>';
                    hospitalDropdown.disabled = true;
                    if (hospitalLoadingMessage) hospitalLoadingMessage.style.display = 'none';
                    return;
                }
                fetchHospitals(pincode, city);
            }

            if (pincodeInput) {
                pincodeInput.addEventListener('input', checkAndFetchHospitals); 
            }
            if (cityInput) {
                cityInput.addEventListener('input', checkAndFetchHospitals);
            }


            function fetchHospitals(pincode, city) {
                 hospitalDropdown.innerHTML = '<option value="" selected>Loading Hospitals</option>';
                 hospitalDropdown.disabled = true;
                 if (hospitalLoadingMessage) hospitalLoadingMessage.style.display = 'block';

                 const pin = encodeURIComponent(pincode);
                 const encodedCity = encodeURIComponent(city);
                 console.log("PIN entered:", pin, "City entered:", city);
                 const apiUrl = `https://sheet2api.com/v1/sCyIADF9TBe7/hospital?pincode=` + pin + `&city=` + encodedCity;

                 console.log(`Workspaceing hospitals from: ${apiUrl}`);

                 fetch(apiUrl)
                     .then(response => {
                         if (!response.ok) {
                             throw new Error(`HTTP error! Status: ${response.status}`);
                         }
                         return response.json();
                     })
                     .then(data => {
                         console.log('Received hospital data:', data);
                         hospitalDropdown.innerHTML = ''; // Clear loading previous options

                         if (data && Object.keys(data).length > 0 && !data.error) {
                             const defaultOption = document.createElement('option');
                             defaultOption.value = "";
                             defaultOption.textContent = "Select a Hospital";
                             hospitalDropdown.appendChild(defaultOption);

                             data.forEach(hospital => {
                                 const option = document.createElement('option');
                                 option.value = hospital.Hospital_Name; // Access the Hospital_Name property
                                 option.textContent = hospital.Hospital_Name; // Display the Hospital_Name
                                 hospitalDropdown.appendChild(option);
                             });
                             hospitalDropdown.disabled = false;
                         } else if (data.error) {
                            const errorOption = document.createElement('option');
                            errorOption.value = "";
                            errorOption.textContent = "Error Loading Hospitals";
                            hospitalDropdown.appendChild(errorOption);
                            hospitalDropdown.disabled = true;
                            console.error('API returned an error:', data.error);
                         }
                         else {
                             const noDataOption = document.createElement('option');
                             noDataOption.value = "";
                             noDataOption.textContent = "No Hospitals Found for this Pincode/City";
                             hospitalDropdown.appendChild(noDataOption);
                             hospitalDropdown.disabled = true;
                         }
                     })
                     .catch(error => {
                         console.error('Error fetching hospitals:', error);
                         hospitalDropdown.innerHTML = '<option value="">-- Error Loading Hospitals --</option>';
                         hospitalDropdown.disabled = true;
                     })
                     .finally(() => {
                         if (hospitalLoadingMessage) hospitalLoadingMessage.style.display = 'none';
                     })
            }
        });

	    </script>
	</body>
</html>
