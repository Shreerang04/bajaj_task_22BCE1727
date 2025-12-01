package com.bajaj.webhook.runner;

import com.bajaj.webhook.dto.WebhookResponse;
import com.bajaj.webhook.service.WebhookService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
@Slf4j
public class ApplicationStartupRunner implements CommandLineRunner {

    private final WebhookService webhookService;

    public ApplicationStartupRunner(WebhookService webhookService) {
        this.webhookService = webhookService;
    }

    @Override
    public void run(String... args) throws Exception {
        log.info("========================================");
        log.info("Starting Bajaj Webhook Qualifier Flow");
        log.info("========================================");
        
        try {
            // Step 1: Generate webhook and get access token
            log.info("Step 1: Generating webhook...");
            WebhookResponse webhookResponse = webhookService.generateWebhook();
            
            if (webhookResponse == null || webhookResponse.getAccessToken() == null) {
                log.error("Failed to generate webhook or access token is null");
                return;
            }
            
            // Step 2: Determine which SQL query to use based on registration number
            log.info("Step 2: Determining appropriate SQL query...");
            String sqlQuery = webhookService.determineQuery();
            
            // Step 3: Submit the solution
            log.info("Step 3: Submitting solution...");
            webhookService.submitSolution(sqlQuery, webhookResponse.getAccessToken());
            
            log.info("========================================");
            log.info("Bajaj Webhook Qualifier Flow Completed Successfully!");
            log.info("========================================");
            
        } catch (Exception e) {
            log.error("========================================");
            log.error("Error in Bajaj Webhook Qualifier Flow: {}", e.getMessage(), e);
            log.error("========================================");
            throw e;
        }
    }
}

