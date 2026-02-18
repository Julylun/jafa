package com.julylun.jafa_be.models.entities;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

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

    private boolean alive;

    private String image;

    private Long positionX;

    private Long positionY;

    @OneToOne()
    @JoinColumn(name = "dad_id")
    @JsonIgnoreProperties({"dad", "mom"})
    private NodeEntity dad;

    @OneToOne()
    @JoinColumn(name = "mom_id")
    @JsonIgnoreProperties({"dad", "mom"})
    private NodeEntity mom;
}
