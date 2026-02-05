package com.julylun.jafa_be.services;

import java.util.List;

import org.springframework.stereotype.Service;

import com.julylun.jafa_be.models.entities.NodeEntity;
import com.julylun.jafa_be.repositories.NodeRepository;

@Service
public class NodeService {

    private final NodeRepository nodeRepository;

    public NodeService(NodeRepository nodeRepository) {
        this.nodeRepository = nodeRepository;
    }

    public List<NodeEntity> getAll() {
        return this.nodeRepository.findAll();
    }

    public NodeEntity getById(Long id) {
        return this.nodeRepository.findById(id)
        .orElse(null);
    }

    public NodeEntity create(NodeEntity nodeEntity) {
        return this.nodeRepository.save(nodeEntity);
    }
}
