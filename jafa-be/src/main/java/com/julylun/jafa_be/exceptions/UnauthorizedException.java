package com.julylun.jafa_be.exceptions;

public class UnauthorizedException extends RuntimeException {
    private int code = 401;
    public int getCode() {
        return code;
    }
    public UnauthorizedException(String message) {
        super(message);
    }
}
