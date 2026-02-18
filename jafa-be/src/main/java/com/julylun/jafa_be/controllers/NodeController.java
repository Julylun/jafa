package com.julylun.jafa_be.controllers;

import com.julylun.jafa_be.dtos.node.NodeCreateDto;
import com.julylun.jafa_be.exceptions.InternalServerErrorException;
import com.julylun.jafa_be.exceptions.MethodArgumentNotValidException;
import com.julylun.jafa_be.exceptions.NotFoundException;
import com.julylun.jafa_be.models.entities.NodeEntity;
import com.julylun.jafa_be.models.response.ApiResponse;
import com.julylun.jafa_be.services.NodeService;

import java.util.List;
import java.util.Objects;
import java.util.Objects;
import org.springframework.http.ResponseEntity;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/node")
public class NodeController {

    private final NodeService nodeService;

    public NodeController(NodeService nodeService) {
        this.nodeService = nodeService;
    }

    @GetMapping
    public ResponseEntity<ApiResponse<List<NodeEntity>>> getAll() {
        List<NodeEntity> nodes = this.nodeService.getAll();

        System.out.print(nodes);
        return ResponseEntity.ok(
            ApiResponse.<List<NodeEntity>>builder()
            .code(200)
            .message("Successfully")
            .result(nodes)
            .build()
        );
    }

    @PostMapping
    public ResponseEntity<ApiResponse<NodeEntity>> create(
        @ModelAttribute NodeCreateDto nodeCreateDto
    ) {
        // try{
        if (
            Objects.isNull(nodeCreateDto)
        ) throw new MethodArgumentNotValidException("Missing payload");

        NodeEntity nodeEntity = new NodeEntity();

        // Do their mom & dad exist
        if (Objects.nonNull(nodeCreateDto.dadId)) {
            NodeEntity dadNodeEntity = this.nodeService.getById(
                nodeCreateDto.dadId
            );
            if (Objects.isNull(dadNodeEntity)) throw new NotFoundException(
                "Dad does not exist in database"
            );
            nodeEntity.setDad(dadNodeEntity);
        }

        if (Objects.nonNull(nodeCreateDto.monId)) {
            NodeEntity momNodeEntity = this.nodeService.getById(
                nodeCreateDto.monId
            );
            if (Objects.isNull(momNodeEntity)) throw new NotFoundException(
                "Mom does not exist in database"
            );
            nodeEntity.setMom(momNodeEntity);
        }

        nodeEntity.setLastName(nodeCreateDto.lastName);
        nodeEntity.setFirstName(nodeCreateDto.firstName);
        nodeEntity.setPositionX(nodeCreateDto.positionX);
        nodeEntity.setPositionY(nodeCreateDto.positionY);
        nodeEntity.setAlive(nodeCreateDto.alive);

        if (Objects.nonNull(nodeCreateDto.image)) nodeEntity.setImage(
            nodeCreateDto.image
        );

        NodeEntity savedNode = nodeService.create(nodeEntity);
        if (Objects.isNull(savedNode)) throw new InternalServerErrorException(
            "Can not save node to database. An unknown error occured."
        );

        ApiResponse response = ApiResponse.<NodeEntity>builder()
            .code(200)
            .message("Create node successfully")
            .result(savedNode)
            .build();

        return ResponseEntity.ok(response);
        // } catch (Exception e) {
        //     e.printStackTrace();
        //     ApiResponse response = ApiResponse.<NodeEntity>builder()
        //             .code(500)
        //             .message("Failed while creating node")
        //             .result(null)
        //             .build();

        //     return ResponseEntity.ofNullable(response);
        // }
    }
}
