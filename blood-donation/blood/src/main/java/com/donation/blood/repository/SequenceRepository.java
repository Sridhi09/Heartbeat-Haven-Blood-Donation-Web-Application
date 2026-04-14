package com.donation.blood.repository;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.donation.blood.entities.SequenceEntity;

@Repository
public interface SequenceRepository extends JpaRepository<SequenceEntity, String> {

	@Modifying
	@Transactional
	@Query(value = "UPDATE sequence_table SET lastvalue = lastvalue + 1 WHERE id = :id", nativeQuery = true)
    Integer incrementSequence(@Param("id") String id);
	
	@Query(value = "SELECT lastvalue FROM sequence_table WHERE id = :id", nativeQuery = true)
	Long getLastValue(@Param("id") String id);
}
