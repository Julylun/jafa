package com.julylun.jafa_be;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import io.swagger.v3.oas.annotations.info.Contact;
import io.swagger.v3.oas.annotations.info.Info;
import io.swagger.v3.oas.annotations.info.License;

@SpringBootApplication
@OpenAPIDefinition(
	info = @Info(
		title = "Jafa BE API",
		version = "0.0.1-SNAPSHOT",
		description = "Demo project for Spring Boot",
		contact = @Contact(
			name = "Julylun",
			email = "julylun.dev@gmail.com"
		),
		license = @License(
			name = "Apache 2.0"
		)
	)
)
public class JafaBeApplication {

	public static void main(String[] args) {
		SpringApplication.run(JafaBeApplication.class, args);
	}

}
