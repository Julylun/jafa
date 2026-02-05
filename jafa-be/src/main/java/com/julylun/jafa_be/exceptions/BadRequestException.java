package com.julylun.jafa_be.exceptions;

public class BadRequestException extends RuntimeException {
    public int code = 400;
    public int getCode() {
        return code;
    }
    public BadRequestException(String message) {
        super(message);
    }
}
