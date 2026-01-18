# Service Two

A Spring Boot microservice that provides REST APIs and registers with Eureka Server.

## Port
8081

## Endpoints
- `GET /service2/get` - Returns response from Service Two
- `GET /service2/health` - Health check endpoint

## Running
```bash
./mvnw spring-boot:run
```

## Package Structure
```
com.example.servicetwo/
├── ServicetwoApplication.java     # Main application class
└── controller/
    └── ServiceTwoController.java   # REST controller
```

## Configuration
- Registers as: `SERVICETWO`
- Eureka URL: http://localhost:8761/eureka/
