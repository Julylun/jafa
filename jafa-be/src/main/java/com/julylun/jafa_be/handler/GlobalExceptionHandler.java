package com.julylun.jafa_be.handler;

import com.julylun.jafa_be.exceptions.BadRequestException;
import com.julylun.jafa_be.exceptions.ConflictException;
import com.julylun.jafa_be.exceptions.ForbiddenException;
import com.julylun.jafa_be.exceptions.InternalServerErrorException;
import com.julylun.jafa_be.exceptions.MethodArgumentNotValidException;
import com.julylun.jafa_be.exceptions.MethodNotAllowedException;
import com.julylun.jafa_be.exceptions.NotFoundException;
import com.julylun.jafa_be.exceptions.UnauthorizedException;
import com.julylun.jafa_be.models.response.ApiResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.ErrorResponse;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(BadRequestException.class)
    public ResponseEntity<ApiResponse> handleBadRequestException(
        BadRequestException ex
    ) {
        ApiResponse response = ApiResponse.builder()
            .code(ex.getCode())
            .message(ex.getMessage())
            .build();
        return ResponseEntity.ok(response);
    }

    @ExceptionHandler(UnauthorizedException.class)
    public ResponseEntity<ApiResponse> handleUnauthorizedException(
        UnauthorizedException ex
    ) {
        ApiResponse response = ApiResponse.builder()
            .code(ex.getCode())
            .message(ex.getMessage())
            .build();
        return ResponseEntity.ok(response);
    }

    @ExceptionHandler(ForbiddenException.class)
    public ResponseEntity<ApiResponse> handleForbiddenException(
        ForbiddenException ex
    ) {
        ApiResponse response = ApiResponse.builder()
            .code(ex.getCode())
            .message(ex.getMessage())
            .build();
        return ResponseEntity.ok(response);
    }

    @ExceptionHandler(NotFoundException.class)
    public ResponseEntity<ApiResponse> handleNotFoundException(
        NotFoundException ex
    ) {
        ApiResponse response = ApiResponse.builder()
            .code(ex.getCode())
            .message(ex.getMessage())
            .build();
        return ResponseEntity.ok(response);
    }

    @ExceptionHandler(MethodNotAllowedException.class)
    public ResponseEntity<ApiResponse> handleMethodNotAllowedException(
        MethodNotAllowedException ex
    ) {
        ApiResponse response = ApiResponse.builder()
            .code(ex.getCode())
            .message(ex.getMessage())
            .build();
        return ResponseEntity.ok(response);
    }

    @ExceptionHandler(ConflictException.class)
    public ResponseEntity<ApiResponse> handleConflictException(
        ConflictException ex
    ) {
        ApiResponse response = ApiResponse.builder()
            .code(ex.getCode())
            .message(ex.getMessage())
            .build();
        return ResponseEntity.ok(response);
    }

    @ExceptionHandler(InternalServerErrorException.class)
    public ResponseEntity<ApiResponse> handleInternalServerError(
        InternalServerErrorException ex
    ) {
        ApiResponse response = ApiResponse.builder()
            .code(ex.getCode())
            .message(ex.getMessage())
            .build();
        return ResponseEntity.ok(response);
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ApiResponse> handleMethodArgumentNotValidException(
        MethodArgumentNotValidException ex
    ) {
        ApiResponse response = ApiResponse.builder()
            .code(ex.getCode())
            .message(ex.getMessage())
            .build();

        return ResponseEntity.ok(response);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiResponse> handleGlobalException(Exception ex) {
        // Log the exception for debugging purposes
        ex.printStackTrace();

        ApiResponse response = ApiResponse.builder()
            .code(500)
            .message("An unexpected internal server error has occurred.")
            .build();
        return ResponseEntity.ok(response);
    }
}
