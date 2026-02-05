package com.julylun.jafa_be.exceptions;

public class ConflictException extends RuntimeException {
    public int code = 409;
    public int getCode() {
        return code;
    }
    public ConflictException(String message) {
        super(message);
    }
}
