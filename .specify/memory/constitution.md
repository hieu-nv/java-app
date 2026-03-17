<!--
Sync Impact Report:
- Version change: 1.3.0 → 1.3.1
- List of modified principles:
  - VI. Feature-Based Structure (clarified package naming for API inbound adapters)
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

### VI. Feature-Based Structure
The codebase MUST be organized by business feature. Within each Hexagonal layer (Domain, 
Application, Adapters), code should be grouped into feature-specific packages. This ensures that 
all components related to a single business capability are co-located, improving discoverability 
and reducing cognitive load during maintenance.

**Package Naming Convention**:
- Inbound adapters (Web controllers) → `com.hieunv.app.api.[feature]`  
- Outbound adapters (Persistence) → `com.hieunv.app.data.adapter.out.[feature]`  
- Domain model / ports / services → `com.hieunv.app.core.[feature]`

### VII. MyBatis for Data Access
MyBatis MUST be used for the data layer implementation. All database interactions must be 
orchestrated via MyBatis mappers. SQL queries should be maintained in XML mapper files to 
ensure clear separation between Java code and data access logic, facilitating easier 
optimization and maintenance of complex queries.

## Additional Constraints

The technology stack is mandated as **Java 25**, **Spring Boot 4.0.3**, and **MyBatis**. These 
MUST be used for all new feature implementations. The frameworks must be employed in a way 
that supports the separation of concerns required by Hexagonal Architecture. Dependency 
Injection must be used to wire Adapters (including MyBatis-based Persistence Adapters) to Ports.

## Development Workflow

1. All feature work begins with a Specification and Implementation Plan.
2. Architecture must be reviewed against Hexagonal principles before implementation.
3. Units tests are mandatory for the Domain. Integration tests are required for Adapters.
4. Pull Requests must be verified against this constitution before approval.

## Governance

This constitution is the foundational document for the project and supersedes all other 
practices. 

### Amendment Procedure
Amendments are proposed via Pull Requests to this file. All active developers must be notified 
of proposed changes. Once approved, the version must be bumped and the `LAST_AMENDED_DATE` 
updated.

### Versioning Policy
We follow semantic versioning for this constitution:
- **MAJOR**: Backward incompatible changes to core principles or fundamental re-architecture.
- **MINOR**: Addition of new principles (like MyBatis adoption) or material expansion of guidance.
- **PATCH**: Clarifications, wording improvements, or non-semantic refinements.

### Compliance Review
Every Implementation Plan (`plan.md`) must include a "Constitution Check". Pull Requests that 
violate these principles without explicit, documented justification in the approved plan will 
be rejected. Periodic compliance reviews will be conducted as part of the project's technical 
governance.

**Version**: 1.3.1 | **Ratified**: 2026-03-15 | **Last Amended**: 2026-03-17
