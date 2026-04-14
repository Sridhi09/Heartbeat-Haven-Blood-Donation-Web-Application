package com.donation.blood.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.donation.blood.entities.Donor;
//import com.donation.blood.entities.Hospitals;

@Repository
public interface DonorRepository extends JpaRepository<Donor, Integer>{
	
	@Query("SELECT d.hospitalName, d.bloodGroup, COUNT(d) FROM Donor d WHERE d.pin = :pin AND d.bloodGroup = :bloodGroup GROUP BY d.hospitalName, d.bloodGroup")
	List<Object[]> getDonorsByBgroup(@Param("pin") String pin, @Param("bloodGroup") String bloodGroup);

	@Query("from Donor d where d.email = ?1 or d.aadhaarNo = ?2")
	Donor findByEmailOrAadhaar(String email, String aadhaarNo);
	
	@Query("SELECT d.hospitalName, d.bloodGroup, COUNT(d) FROM Donor d GROUP BY d.hospitalName, d.bloodGroup")
	List<Object[]> countBloodGroupsByHospital(@Param("pin") String pin);
	
	@Query("SELECT h.hospitalName, h.address, h.contact, h.email "
			+ "FROM Hospitals h JOIN Donor d ON h.hospitalName = d.hospitalName "
			+ "WHERE d.pin = :pin AND d.bloodGroup = :bloodGroup "
			+ "AND (:city IS NULL OR :city = '' OR h.city = :city) "
			+ "GROUP BY h.hospitalName, h.address, h.contact, h.email")
	List<Object[]> getHospitalDonorDetails(@Param("pin") String pin, @Param("bloodGroup") String bloodGroup, @Param("city") String city);
		
		
	@Query("SELECT d FROM Donor d WHERE d.pin = :pin AND d.bloodGroup = :bloodGroup AND (:city IS NULL OR d.city = :city)")
	List<Donor> findByPinAndCityAndBloodGroup(String pin, String city, String bloodGroup);

}
