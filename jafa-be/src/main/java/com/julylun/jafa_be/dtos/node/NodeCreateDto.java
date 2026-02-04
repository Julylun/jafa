package com.julylun.jafa_be.dtos.node;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class NodeCreateDto {
    @NotNull(message = "Firstname should not be null")
    @NotBlank(message = "Firstname should not be blank")
    public String firstName;

    @NotNull(message = "Lastname should not be null")
    @NotBlank(message = "Lastname should not be blank")
    public String lastName;

    public boolean isAlive = true;
    public String image = "__default__";

    @NotNull(message = "Position X should not be null")
    public Long positionX;

    @NotNull(message = "Position Y should not be null")
    public Long positionY;

    public Long dadId;
    public Long monId;
}
