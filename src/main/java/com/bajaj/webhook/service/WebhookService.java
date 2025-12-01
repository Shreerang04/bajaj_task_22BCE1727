package com.bajaj.webhook.service;

import com.bajaj.webhook.constants.SqlQueries;
import com.bajaj.webhook.dto.SolutionRequest;
import com.bajaj.webhook.dto.WebhookRequest;
import com.bajaj.webhook.dto.WebhookResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
@Slf4j
public class WebhookService {

    private final RestTemplate restTemplate;

    @Value("${student.name}")
    private String studentName;

    @Value("${student.regNo}")
    private String regNo;

    @Value("${student.email}")
    private String studentEmail;

    @Value("${api.webhook.generate}")
    private String generateWebhookUrl;

    @Value("${api.webhook.submit}")
    private String submitWebhookUrl;

    public WebhookService(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }

    /**
     * Generates webhook by sending POST request with student details
     */
    public WebhookResponse generateWebhook() {
        log.info("Generating webhook for student: {}", studentName);
        
        WebhookRequest request = new WebhookRequest(studentName, regNo, studentEmail);
        
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        
        HttpEntity<WebhookRequest> entity = new HttpEntity<>(request, headers);
        
        try {
            ResponseEntity<WebhookResponse> response = restTemplate.postForEntity(
                generateWebhookUrl, 
                entity, 
                WebhookResponse.class
            );
            
            WebhookResponse webhookResponse = response.getBody();
            log.info("Webhook generated successfully. Webhook URL: {}", webhookResponse.getWebhook());
            
            return webhookResponse;
        } catch (Exception e) {
            log.error("Error generating webhook: {}", e.getMessage(), e);
            throw new RuntimeException("Failed to generate webhook", e);
        }
    }

    /**
     * Determines which SQL query to use based on registration number
     * If last 2 digits are odd -> ODD_QUERY
     * If last 2 digits are even -> EVEN_QUERY
     */
    public String determineQuery() {
        log.info("Determining query for registration number: {}", regNo);
        
        // Extract last 2 digits
        String lastTwoDigits = regNo.substring(regNo.length() - 2);
        int lastTwoDigitsInt = Integer.parseInt(lastTwoDigits);
        
        boolean isOdd = lastTwoDigitsInt % 2 != 0;
        
        log.info("Last two digits: {}, IsOdd: {}", lastTwoDigits, isOdd);
        
        if (isOdd) {
            log.info("Using ODD query (highest salaried employee per department)");
            return SqlQueries.ODD_QUERY;
        } else {
            log.info("Using EVEN query (average age and employee list for salaries > 70,000)");
            return SqlQueries.EVEN_QUERY;
        }
    }

    /**
     * Submits the final SQL query solution to the webhook URL with JWT token
     */
    public void submitSolution(String query, String accessToken) {
        log.info("Submitting solution to webhook");
        
        SolutionRequest request = new SolutionRequest(query);
        
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.set("Authorization", accessToken);
        
        HttpEntity<SolutionRequest> entity = new HttpEntity<>(request, headers);
        
        try {
            ResponseEntity<String> response = restTemplate.postForEntity(
                submitWebhookUrl, 
                entity, 
                String.class
            );
            
            log.info("Solution submitted successfully. Response: {}", response.getBody());
            log.info("HTTP Status: {}", response.getStatusCode());
        } catch (Exception e) {
            log.error("Error submitting solution: {}", e.getMessage(), e);
            throw new RuntimeException("Failed to submit solution", e);
        }
    }
}

