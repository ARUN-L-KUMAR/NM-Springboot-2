# Spring Boot Microservices with Eureka

A microservices architecture project using Spring Boot, Spring Cloud Netflix Eureka for service discovery, and Spring Cloud Gateway for API routing.

## Project Structure

```
eureka-microservices/
│
├── eureka-server/          # Service Discovery Server (Port: 8761)
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       │   └── com/example/gatewayserver/
│   │       │       └── GatewayserverApplication.java
│   │       └── resources/
│   │           └── application.properties
│   ├── pom.xml
│   └── mvnw, mvnw.cmd
│
├── service-one/            # Microservice 1 (Port: 8080)
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       │   └── com/example/serviceone/
│   │       │       ├── ServiceoneApplication.java
│   │       │       └── controller/
│   │       │           └── ServiceOneController.java
│   │       └── resources/
│   │           └── application.properties
│   ├── pom.xml
│   └── mvnw, mvnw.cmd
│
├── service-two/            # Microservice 2 (Port: 8081)
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       │   └── com/example/servicetwo/
│   │       │       ├── ServicetwoApplication.java
│   │       │       └── controller/
│   │       │           └── ServiceTwoController.java
│   │       └── resources/
│   │           └── application.properties
│   ├── pom.xml
│   └── mvnw, mvnw.cmd
│
└── api-gateway/            # API Gateway (Port: 8082)
    ├── src/
    │   └── main/
    │       ├── java/
    │       │   └── com/example/gatewayclient/
    │       │       ├── GatewayclientApplication.java
    │       │       └── config/
    │       │           └── GatewayConfig.java
    │       └── resources/
    │           └── application.properties
    ├── pom.xml
    └── mvnw, mvnw.cmd
```

## Services Overview

### 1. Eureka Server (Port: 8761)
- **Purpose**: Service Discovery Server
- **Technology**: Spring Cloud Netflix Eureka Server
- **URL**: http://localhost:8761
- **Description**: Manages service registration and discovery for all microservices

### 2. Service One (Port: 8080)
- **Purpose**: Business Microservice
- **Endpoints**:
  - `GET /service1/get` - Returns response from Service One
  - `GET /service1/health` - Health check endpoint
- **Registration**: Registers with Eureka Server as `SERVICEONE`

### 3. Service Two (Port: 8081)
- **Purpose**: Business Microservice
- **Endpoints**:
  - `GET /service2/get` - Returns response from Service Two
  - `GET /service2/health` - Health check endpoint
- **Registration**: Registers with Eureka Server as `SERVICETWO`

### 4. API Gateway (Port: 8082)
- **Purpose**: API Gateway for routing requests
- **Technology**: Spring Cloud Gateway
- **Routes**:
  - `/service1/**` → Service One (via load balancer)
  - `/service2/**` → Service Two (via load balancer)
- **URL**: http://localhost:8082

## Running the Application

### Prerequisites
- Java 17 or higher
- Maven (or use included Maven wrapper)

### Start Order (Important!)

1. **Start Eureka Server first:**
   ```bash
   cd eureka-server
   ./mvnw spring-boot:run
   ```
   Wait until you see: "Started GatewayserverApplication"

2. **Start Service One:**
   ```bash
   cd service-one
   ./mvnw spring-boot:run
   ```

3. **Start Service Two:**
   ```bash
   cd service-two
   ./mvnw spring-boot:run
   ```

4. **Start API Gateway:**
   ```bash
   cd api-gateway
   ./mvnw spring-boot:run
   ```

### Windows Commands
Use `mvnw.cmd` instead of `./mvnw` on Windows:
```cmd
cd eureka-server
mvnw.cmd spring-boot:run
```

## Testing the Services

### Direct Service Access:
- Service One: http://localhost:8080/service1/get
- Service Two: http://localhost:8081/service2/get

### Via API Gateway:
- Service One: http://localhost:8082/service1/get
- Service Two: http://localhost:8082/service2/get

### Eureka Dashboard:
- View registered services: http://localhost:8761

## Configuration Files

### Eureka Server (application.properties)
```properties
spring.application.name=gatewayserver
server.port=8761
eureka.client.registerWithEureka=false
eureka.client.fetchRegistry=false
```

### Service One (application.properties)
```properties
spring.application.name=serviceone
server.port=8080
eureka.client.serviceUrl.defaultZone=http://localhost:8761/eureka/
```

### Service Two (application.properties)
```properties
spring.application.name=servicetwo
server.port=8081
eureka.client.serviceUrl.defaultZone=http://localhost:8761/eureka/
```

### API Gateway (application.properties)
```properties
spring.application.name=gatewayclient
server.port=8082
eureka.client.registerWithEureka=true
eureka.client.fetchRegistry=true
eureka.client.serviceUrl.defaultZone=http://localhost:8761/eureka/
```

## Architecture Diagram

```
                    ┌─────────────────┐
                    │  Eureka Server  │
                    │   Port: 8761    │
                    └────────┬────────┘
                             │
            ┌────────────────┼────────────────┐
            │                │                │
            ▼                ▼                ▼
    ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
    │ Service One  │ │ Service Two  │ │ API Gateway  │
    │  Port: 8080  │ │  Port: 8081  │ │  Port: 8082  │
    └──────────────┘ └──────────────┘ └──────┬───────┘
                                              │
                                              ▼
                                        ┌──────────┐
                                        │  Client  │
                                        └──────────┘
```

## Key Technologies
- **Spring Boot**: 3.1.4
- **Spring Cloud**: 2022.0.4
- **Java**: 17
- **Spring Cloud Netflix Eureka**: Service Discovery
- **Spring Cloud Gateway**: API Gateway & Routing
- **Spring Web**: REST APIs

## Best Practices Implemented
1. ✅ Proper package structure (controller, service, config)
2. ✅ Service registration with Eureka
3. ✅ Load-balanced routing via API Gateway
4. ✅ Health check endpoints
5. ✅ Centralized service discovery
6. ✅ RESTful API design
7. ✅ Maven wrapper included

## Troubleshooting

### Port Already in Use
If you get a "Port already in use" error:
- Check running processes: `netstat -ano | findstr :8080`
- Kill the process or change the port in application.properties

### Service Not Registering
- Ensure Eureka Server is running first
- Check the Eureka URL in application.properties
- Wait 30-60 seconds for registration to complete

### Cannot Access via Gateway
- Verify all services are registered in Eureka Dashboard
- Check Gateway routing configuration in GatewayConfig.java
- Ensure service names match in configuration

## Future Enhancements
- Add Spring Cloud Config Server for centralized configuration
- Implement Circuit Breaker pattern (Resilience4j)
- Add distributed tracing (Sleuth + Zipkin)
- Implement API authentication/authorization
- Add Swagger/OpenAPI documentation
- Implement database integration
- Add logging with ELK stack

## License
This is an educational project for learning Spring Boot Microservices.
