package com.julylun.jafa_be.exceptions;

public class MethodArgumentNotValidException extends RuntimeException {

    public int code = 400;

    public int getCode() {
        return code;
    }

    public MethodArgumentNotValidException(String message) {
        super(message);
    }
}
