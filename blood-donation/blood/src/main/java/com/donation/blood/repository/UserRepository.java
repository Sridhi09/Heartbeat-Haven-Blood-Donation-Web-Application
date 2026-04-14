package com.donation.blood.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.donation.blood.entities.User;

public interface UserRepository extends JpaRepository<User, Long> {

	@Query("from User where email = ?1")
	User findByEmailId(String email);
}
