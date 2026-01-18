# API Gateway

Spring Cloud Gateway that routes requests to microservices with load balancing.

## Port
8082

## Routes
- `/service1/**` → Service One (lb://serviceone)
- `/service2/**` → Service Two (lb://servicetwo)

## Running
```bash
./mvnw spring-boot:run
```

## Package Structure
```
com.example.gatewayclient/
├── GatewayclientApplication.java  # Main application class
└── config/
    └── GatewayConfig.java          # Gateway routing configuration
```

## Usage
Instead of calling services directly, use the gateway:
- http://localhost:8082/service1/get
- http://localhost:8082/service2/get

## Benefits
- Single entry point for all services
- Load balancing
- Service discovery integration
- Centralized routing logic
