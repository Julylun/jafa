package com.julylun.jafa_be.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.julylun.jafa_be.models.entities.NodeEntity;

@Repository
public interface NodeRepository extends JpaRepository<NodeEntity, Long>{
}
