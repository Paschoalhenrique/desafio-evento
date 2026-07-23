package com.phsoftware.desafioEvento;

import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@ComponentScan({"com.phsoftware"})
public class DesafioEventoApplication implements CommandLineRunner {

	public static void main(String[] args) {
		SpringApplication.run(DesafioEventoApplication.class, args);

	}

	@Override
	public void run(String... args) throws Exception {
		System.out.println("Desafio Dev Superior aceito!");
	}
}
