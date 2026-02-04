package com.julylun.jafa_be.controllers;

import java.util.Objects;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.julylun.jafa_be.dtos.node.NodeCreateDto;
import com.julylun.jafa_be.models.entities.NodeEntity;
import com.julylun.jafa_be.models.response.ApiResponse;
import com.julylun.jafa_be.services.NodeService;

import org.springframework.web.bind.annotation.PostMapping;

@RestController
@RequestMapping("/api/node")
public class NodeController {

    private final NodeService nodeService;

    public NodeController(NodeService nodeService) {
        this.nodeService = nodeService;
    }

    @GetMapping
    public String getAll() {
        return "Hello world";
    }

    @PostMapping()
    public ResponseEntity<ApiResponse<NodeEntity>> create(@ModelAttribute NodeCreateDto nodeCreateDto) {
        try {
            if (Objects.isNull(nodeCreateDto))
                throw new Exception("Error");

            NodeEntity nodeEntity = new NodeEntity();

            // Do their mom & dad exist
            if (Objects.nonNull(nodeCreateDto.dadId)) {
                NodeEntity dadNodeEntity = this.nodeService.getById(nodeCreateDto.dadId);
                if (Objects.isNull(dadNodeEntity))
                    throw new Exception("Error");
                nodeEntity.setDad(dadNodeEntity);
            }

            if (Objects.nonNull(nodeCreateDto.monId)) {
                NodeEntity momNodeEntity = this.nodeService.getById(nodeCreateDto.monId);

                if (Objects.isNull(momNodeEntity))
                    throw new Exception("Error");
                nodeEntity.setMom(momNodeEntity);
            }

            nodeEntity.setLastName(nodeCreateDto.lastName);
            nodeEntity.setFirstName(nodeCreateDto.firstName);
            nodeEntity.setPositionX(nodeCreateDto.positionX);
            nodeEntity.setPositionY(nodeCreateDto.positionY);
            nodeEntity.setAlive(nodeCreateDto.isAlive);

            if (Objects.nonNull(nodeCreateDto.image))
                nodeEntity.setImage(nodeCreateDto.image);

            NodeEntity savedNode = nodeService.create(nodeEntity);
            if (Objects.isNull(savedNode))
                throw new Exception("Error");

            ApiResponse response = ApiResponse.<NodeEntity>builder()
                    .code(200)
                    .message("Create node successfully")
                    .result(savedNode)
                    .build();

            return ResponseEntity.ok(response);
        } catch (Exception e) {
            e.printStackTrace();
            ApiResponse response = ApiResponse.<NodeEntity>builder()
                    .code(500)
                    .message("Failed while creating node")
                    .result(null)
                    .build();

            return ResponseEntity.ofNullable(response);
        }
    }

}
