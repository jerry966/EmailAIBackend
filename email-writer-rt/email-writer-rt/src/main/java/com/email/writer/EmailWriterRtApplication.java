package com.email.writer;

import jakarta.annotation.PostConstruct;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;

@SpringBootApplication
public class EmailWriterRtApplication {

	public static void main(String[] args) {
		SpringApplication.run(EmailWriterRtApplication.class, args);
	}

	@Configuration
	public static class EnvironmentConfig {

		@Value("${gemini.api.url:}")
		private String geminiApiUrl;

		@Value("${gemini.api.key:}")
		private String geminiApiKey;

		@PostConstruct
		public void validateEnvironment() {
			if (geminiApiUrl == null || geminiApiUrl.isEmpty()) {
				System.err.println("WARNING: GEMINI_URL environment variable is not set!");
			}
			if (geminiApiKey == null || geminiApiKey.isEmpty()) {
				System.err.println("WARNING: GEMINI_KEY environment variable is not set!");
			}
		}
	}
}
