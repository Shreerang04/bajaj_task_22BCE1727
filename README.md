# Bajaj Finserv Health - Qualifier 1 (JAVA)

This Spring Boot application automatically generates a webhook, solves a SQL problem based on the registration number, and submits the solution.

## Overview

The application performs the following steps on startup:
1. Sends a POST request to generate a webhook with student details
2. Determines which SQL problem to solve based on the last two digits of the registration number:
   - **Odd**: Finds the highest salaried employee per department (excluding 1st day payments)
   - **Even**: Calculates average age and employee list for salaries > ₹70,000 per department
3. Submits the SQL query solution to the webhook URL using JWT authentication

## Prerequisites

- Java 17 or higher
- Maven 3.6 or higher

## Configuration

Before building and running the application, update the student details in `src/main/resources/application.properties`:

```properties
student.name=Your Name
student.regNo=Your Registration Number
student.email=your.email@example.com
```

## Building the Application

To build the executable JAR file:

```bash
mvn clean package
```

The JAR file will be generated in the `target/` directory as `bajaj-webhook-qualifier.jar`.

## Running the Application

To run the application:

```bash
java -jar target/bajaj-webhook-qualifier.jar
```

Or using Maven:

```bash
mvn spring-boot:run
```

## Project Structure

```
src/
├── main/
│   ├── java/com/bajaj/webhook/
│   │   ├── BajajWebhookApplication.java       # Main application class
│   │   ├── config/
│   │   │   └── RestTemplateConfig.java        # RestTemplate bean configuration
│   │   ├── constants/
│   │   │   └── SqlQueries.java                # SQL query constants
│   │   ├── dto/
│   │   │   ├── WebhookRequest.java            # Request DTO for webhook generation
│   │   │   ├── WebhookResponse.java           # Response DTO for webhook generation
│   │   │   └── SolutionRequest.java           # Request DTO for solution submission
│   │   ├── runner/
│   │   │   └── ApplicationStartupRunner.java  # CommandLineRunner for startup execution
│   │   └── service/
│   │       └── WebhookService.java            # Service for webhook operations
│   └── resources/
│       └── application.properties             # Application configuration
└── pom.xml                                    # Maven configuration
```

## Technical Details

- **Framework**: Spring Boot 3.2.0
- **Java Version**: 17
- **Build Tool**: Maven
- **HTTP Client**: RestTemplate
- **No controllers**: The flow is triggered automatically on application startup using `CommandLineRunner`
- **JWT Authentication**: Access token from webhook generation is used in Authorization header

## SQL Problems

### ODD Problem
Finds the highest salaried employee per department, excluding payments made on the 1st day of the month.

**Output Columns**: DEPARTMENT_NAME, SALARY, EMPLOYEE_NAME, AGE

### EVEN Problem
Calculates the average age of employees earning more than ₹70,000 per department and provides a comma-separated list of up to 10 employee names.

**Output Columns**: DEPARTMENT_NAME, AVERAGE_AGE, EMPLOYEE_LIST (ordered by DEPARTMENT_ID DESC)

## API Endpoints

- **Webhook Generation**: `https://bfhldevapigw.healthrx.co.in/hiring/generateWebhook/JAVA`
- **Solution Submission**: `https://bfhldevapigw.healthrx.co.in/hiring/testWebhook/JAVA`

## Logs

The application provides detailed logging for each step:
- Webhook generation
- Query determination (based on registration number)
- Solution submission

Check the console output to track the execution flow.

## Author

Developed for Bajaj Finserv Health Qualifier 1 (JAVA)

