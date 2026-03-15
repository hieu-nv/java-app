<!--
Sync Impact Report:
- Version change: 1.0.0 → 1.1.0
- List of modified principles:
  - N/A
- Added sections:
  - N/A
- Removed sections:
  - N/A
- Templates requiring updates:
  - .specify/templates/plan-template.md (✅ updated)
- Follow-up TODOs: N/A
-->

# java-app Constitution

## Core Principles

### I. Hexagonal Architecture
The application MUST follow Hexagonal Architecture (Ports and Adapters) principles. The core business 
logic (Domain) must be isolated from external concerns like databases, APIs, or UI frameworks. All 
external interactions must occur through defined Ports (interfaces) and implemented by Adapters. 
This ensures the system remains testable, maintainable, and decoupled from technology choices.

### II. Test-First (NON-NEGOTIABLE)
TDD is mandatory. Tests must be written and verified to fail before implementation begins. The 
Red-Green-Refactor cycle must be strictly followed. Every feature must be validated through 
automated tests that reflect the requirements in the specification.

### III. Clean Code & SOLID
Code must adhere to SOLID principles and Clean Code practices. Prioritize readability and 
maintainability. Favor composition over inheritance. Small, focused methods and classes are 
expected. All code must be self-documenting as much as possible.

### IV. Domain-Driven Design (DDD)
Use DDD patterns to model the business domain. Maintain a Ubiquitous Language that is shared 
between stakeholders and reflected directly in the codebase. Core logic should reside in 
Entities, Value Objects, and Domain Services.

### V. Observability & Logging
Every major operation MUST be observable. Use structured logging and export meaningful metrics. 
The system must provide enough diagnostic information to troubleshoot issues in production 
without requiring debugger access.

## Additional Constraints

The technology stack is mandated as **Java 25** and **Spring Boot 4**. These MUST be used for 
all new feature implementations. The frameworks must be employed in a way that supports the 
separation of concerns required by Hexagonal Architecture. Dependency Injection must be used 
to wire Adapters to Ports.

## Development Workflow

1. All feature work begins with a Specification and Implementation Plan.
2. Architecture must be reviewed against Hexagonal principles before implementation.
3. Units tests are mandatory for the Domain. Integration tests are required for Adapters.
4. Pull Requests must be verified against this constitution before approval.

## Governance

This constitution is the foundational document for the project and supersedes all other 
practices. Amendments require a version bump and must be documented here. Any deviation from 
these principles must be explicitly justified in the implementation plan.

**Version**: 1.1.0 | **Ratified**: 2026-03-15 | **Last Amended**: 2026-03-15
