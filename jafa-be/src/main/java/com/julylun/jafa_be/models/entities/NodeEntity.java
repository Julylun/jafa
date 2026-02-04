package com.julylun.jafa_be.models.entities;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;
import lombok.Getter;
import lombok.Setter;

@Entity()
@Getter
@Setter
public class NodeEntity {
    @Id()
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String firstName;

    private String lastName;

    private boolean isAlive;

    private String image;

    private Long positionX;

    private Long positionY;

    @OneToOne()
    @JoinColumn(name = "id")
    private NodeEntity dad;

    @OneToOne()
    @JoinColumn(name = "id")
    private NodeEntity mom;
}
