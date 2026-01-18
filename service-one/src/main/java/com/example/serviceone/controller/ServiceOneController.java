package com.example.serviceone.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST Controller for Service One
 * Handles HTTP requests for service1 endpoints
 */
@RestController
@RequestMapping("/service1")
public class ServiceOneController {
    
    @GetMapping("/get")
    public String get() {
        return "Response from Service One";
    }
    
    @GetMapping("/health")
    public String health() {
        return "Service One is running";
    }
}
