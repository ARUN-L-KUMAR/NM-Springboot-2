package com.example.servicetwo.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST Controller for Service Two
 * Handles HTTP requests for service2 endpoints
 */
@RestController
@RequestMapping("/service2")
public class ServiceTwoController {
    
    @GetMapping("/get")
    public String get() {
        return "Response from Service Two";
    }
    
    @GetMapping("/health")
    public String health() {
        return "Service Two is running";
    }
}
