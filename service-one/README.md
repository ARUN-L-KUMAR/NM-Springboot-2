# Service One

A Spring Boot microservice that provides REST APIs and registers with Eureka Server.

## Port
8080

## Endpoints
- `GET /service1/get` - Returns response from Service One
- `GET /service1/health` - Health check endpoint

## Running
```bash
./mvnw spring-boot:run
```

## Package Structure
```
com.example.serviceone/
├── ServiceoneApplication.java    # Main application class
└── controller/
    └── ServiceOneController.java  # REST controller
```

## Configuration
- Registers as: `SERVICEONE`
- Eureka URL: http://localhost:8761/eureka/
