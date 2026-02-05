package com.julylun.jafa_be.exceptions;

public class MethodNotAllowedException extends RuntimeException {
    private int code = 405;
    public int getCode() {
        return code;
    }
    public MethodNotAllowedException(String message) {
        super(message);
    }
}
