# Eureka Server

Service Discovery Server using Spring Cloud Netflix Eureka.

## Purpose
Manages service registration and discovery for all microservices in the architecture.

## Port
8761

## Endpoints
- Dashboard: http://localhost:8761
- API: http://localhost:8761/eureka/apps

## Running
```bash
./mvnw spring-boot:run
```

## Notes
- Must be started FIRST before any other services
- All microservices will register with this server
- Provides a web dashboard to view registered services
