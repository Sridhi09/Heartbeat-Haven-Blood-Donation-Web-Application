package com.donation.blood.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.donation.blood.entities.Requests;

public interface RequestRepository extends JpaRepository<Requests, Integer> {

}
