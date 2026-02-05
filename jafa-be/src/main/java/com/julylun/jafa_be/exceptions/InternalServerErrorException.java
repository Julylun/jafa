package com.julylun.jafa_be.exceptions;

public class InternalServerErrorException extends RuntimeException {
    private int code = 500;
    public int getCode() {
        return code;
    }
    public InternalServerErrorException(String message) {
        super(message);
    }
}
