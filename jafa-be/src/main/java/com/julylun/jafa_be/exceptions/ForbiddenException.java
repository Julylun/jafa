package com.julylun.jafa_be.exceptions;

public class ForbiddenException extends RuntimeException {
    public int code = 403;
    public int getCode() {
        return code;
    }
    public ForbiddenException(String message) {
        super(message);
    }
}
