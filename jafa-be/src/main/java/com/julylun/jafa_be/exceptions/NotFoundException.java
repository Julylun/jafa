package com.julylun.jafa_be.exceptions;

public class NotFoundException extends RuntimeException {
    public int code = 404;
    public int getCode() {
        return code;
    }
    public NotFoundException(String message) {
        super(message);
    }
}
