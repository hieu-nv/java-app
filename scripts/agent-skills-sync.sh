#!/usr/bin/env bash
set -euo pipefail

# Sync skills, agents, instructions, and workflows from upstream source directories
# to the local .agent folder (and .github mirror) for Java hexagonal architecture projects.
#
# Usage: ./agent-skills-sync.sh [-f]
#   -f    Force copy, overwrite existing files

# Source directories (searched in order, first match wins)
SOURCE_DIRS=(
    "../../skills"
    "../../awesome-copilot"
    "../../antigravity-awesome-skills"
)

DEST_DIR="../.agent"
GITHUB_MIRROR="../.github"
GEMINI_MIRROR="../.gemini"
FORCE=false

# Parse arguments
while getopts "f" opt; do
    case $opt in
        f) FORCE=true ;;
        *) echo "Usage: $0 [-f]" >&2; exit 1 ;;
    esac
done

# ─────────────────────────────────────────────
# Skills to copy — curated for Java / Spring Boot hexagonal architecture
# ─────────────────────────────────────────────
COPY_SKILLS=(
    # ── Architecture & Design ─────────────────
    "architecture-blueprint-generator"      # Generate architecture docs
    "create-architectural-decision-record"  # ADR creation
    "technology-stack-blueprint-generator"  # Stack documentation
    "breakdown-epic-arch"                   # Break epics into architecture tasks
    "breakdown-feature-implementation"      # Implementation breakdown
    "breakdown-plan"                        # General planning breakdown
    "cloud-design-patterns"                 # Cloud-native design patterns
    "context-map"                           # DDD context mapping (awesome-copilot)
    "cqrs-implementation"                   # CQRS pattern implementation
    "saga-orchestration"                    # Saga / distributed transaction patterns
    "openapi-spec-generation"              # Generate OpenAPI specs

    # ── Java / Spring Boot ────────────────────
    "java-springboot"                       # Spring Boot best practices
    "java-docs"                             # Java documentation
    "java-junit"                            # JUnit testing for Java
    "java-refactoring-extract-method"       # Extract method refactoring
    "java-refactoring-remove-parameter"     # Remove parameter refactoring
    "java-add-graalvm-native-image-support" # GraalVM native image
    "kotlin-springboot"                     # Kotlin + Spring Boot
    "create-spring-boot-java-project"       # Spring Boot project scaffold
    "create-spring-boot-kotlin-project"     # Spring Boot Kotlin scaffold
    "playwright-java"                       # Playwright E2E for Java

    # ── Code Quality & Review ─────────────────
    "refactor"                              # Refactoring techniques
    "refactor-plan"                         # Structured refactor plans
    "refactor-method-complexity-reduce"    # Reduce method complexity
    "review-and-refactor"                   # Combined review+refactor
    "sql-code-review"                       # SQL review
    "code-exemplars-blueprint-generator"   # Code examples / blueprints
    "production-code-audit"                # Audit production code quality
    "uncle-bob-craft"                       # Clean Code / Uncle Bob principles
    "verification-before-completion"       # Verify before marking done

    # ── API Design & Security ─────────────────
    "api-security-best-practices"           # API security
    "api-security-testing"                  # Security test strategies

    # ── Database ─────────────────────────────
    "database"                              # General database guidance
    "sql-optimization"                      # SQL performance
    "sql-optimization-patterns"             # Reusable SQL patterns
    "sql-pro"                               # Advanced SQL
    "postgresql"                            # PostgreSQL guidance
    "postgresql-optimization"              # PostgreSQL performance
    "postgres-best-practices"              # PostgreSQL best practices

    # ── Testing ───────────────────────────────
    "tdd-workflow"                          # TDD workflow overview
    "tdd-workflows-tdd-cycle"              # Full red-green-refactor cycle
    "tdd-workflows-tdd-red"                # Writing failing tests
    "tdd-workflows-tdd-green"              # Making tests pass
    "tdd-workflows-tdd-refactor"           # Refactor after green
    "test-driven-development"              # TDD philosophy
    "tdd-orchestrator"                     # TDD orchestration
    "test-automator"                        # Automated test builder
    "unit-testing-test-generate"           # Auto-generate unit tests
    "testing-patterns"                     # Reusable test patterns
    "testing-qa"                            # QA guidance
    "playwright-skill"                     # Playwright cross-platform

    # ── Documentation ────────────────────────
    "create-readme"                         # README generation
    "create-specification"                  # Spec writing
    "create-technical-spike"               # Technical spike docs
    "create-implementation-plan"           # Implementation planning
    "documentation-writer"                 # Documentation authoring
    "create-github-action-workflow-specification" # GH Actions spec
    "create-github-issue-feature-from-specification" # Issue from spec
    "create-github-issues-feature-from-implementation-plan" # Issues from plan
    "create-implementation-plan"           # Implementation planning
    "create-llms"                           # LLMs.txt generation
    "plan-writing"                          # Structured plan writing
    "planning-with-files"                  # File-based planning

    # ── Security ─────────────────────────────
    "security-audit"                        # Security auditing
    "security-auditor"                      # Automated audit guidance
    "security-scanning-security-dependencies" # Dependency vulnerability scanning
    "security-scanning-security-hardening"  # Hardening guidance
    "security-scanning-security-sast"      # SAST scanning
    "privacy-by-design"                    # Privacy engineering
    "pci-compliance"                        # PCI-DSS compliance

    # ── Debugging ────────────────────────────
    "systematic-debugging"                 # Structured debugging approach
    "error-debugging-error-analysis"       # Error analysis patterns
    "postmortem-writing"                   # Incident postmortem docs

    # ── Containerisation & Deployment ────────
    "multi-stage-dockerfile"               # Optimised multi-stage builds
    "devops-rollout-plan"                  # Rollout strategy
    "deployment-procedures"                # Deployment runbooks (if available)
    "on-call-handoff-patterns"             # On-call handoff docs
    "observability-monitoring-slo-implement" # SLO implementation
    "slo-implementation"                   # SLO best practices
    "prometheus-configuration"             # Prometheus / metrics config

    # ── Git Workflow ──────────────────────────
    "conventional-commit"                   # Conventional commit messages
    "git-advanced-workflows"               # Git rebase, cherry-pick, bisect
    "git-commit"                            # Smart commit helper
    "git-flow-branch-creator"              # Git Flow branching
    "gh-cli"                                # GitHub CLI automation
    "git-pr-workflows-git-workflow"        # Full PR workflow
    "git-pr-workflows-pr-enhance"          # PR description enhancement
)

# ─────────────────────────────────────────────
# Agents to copy
# ─────────────────────────────────────────────
COPY_AGENTS=(
    # ── Architecture & Design ─────────────────
    "api-architect.agent.md"               # API architecture specialist
    "arch.agent.md"                         # General architecture agent
    "repo-architect.agent.md"              # Repository architecture
    "se-system-architecture-reviewer.agent.md" # Architecture review
    "principal-software-engineer.agent.md" # Senior engineering guidance
    "modernization.agent.md"               # Legacy modernization agent
    "openapi-to-application.agent.md"      # OpenAPI → application code

    # ── Development & Debugging ───────────────
    "debug.agent.md"                        # Debugging assistant
    "java-mcp-expert.agent.md"             # Java MCP server expert
    "tdd-red.agent.md"                     # TDD red phase
    "tdd-green.agent.md"                   # TDD green phase
    "tdd-refactor.agent.md"               # TDD refactor phase

    # ── Research & Planning ───────────────────
    "research-technical-spike.agent.md"    # Technical spike research
    "task-researcher.agent.md"             # Task research agent
    "task-planner.agent.md"               # Task planning
    "implementation-plan.agent.md"        # Implementation plan generation
    "plan.agent.md"                        # General planning agent

    # ── Security & Compliance ─────────────────
    "se-security-reviewer.agent.md"        # Security review specialist

    # ── CI/CD & DevOps ────────────────────────
    "se-gitops-ci-specialist.agent.md"     # CI/CD GitOps specialist
    "github-actions-expert.agent.md"       # GitHub Actions workflows

    # ── Testing ───────────────────────────────
    "playwright-tester.agent.md"           # E2E testing with Playwright
    "polyglot-test-builder.agent.md"       # Cross-language test builder
    "polyglot-test-fixer.agent.md"         # Test fix assistant
    "polyglot-test-generator.agent.md"     # Test generation
    "polyglot-test-implementer.agent.md"   # Test implementation
    "polyglot-test-linter.agent.md"        # Test linting
    "polyglot-test-planner.agent.md"       # Test planning
    "polyglot-test-researcher.agent.md"    # Test research
    "polyglot-test-tester.agent.md"        # Test runner assistant

    # ── Context & Meta ────────────────────────
    "context-architect.agent.md"           # Context engineering
    "4.1-Beast.agent.md"                   # General purpose beast mode
    "Thinking-Beast-Mode.agent.md"         # Extended thinking mode
    "doublecheck.agent.md"                 # Double-check / validation agent
    "se-technical-writer.agent.md"         # Technical writing specialist
)

# ─────────────────────────────────────────────
# Instructions to copy
# ─────────────────────────────────────────────
COPY_INSTRUCTIONS=(
    # ── Agent Foundation ──────────────────────
    "agent-safety.instructions.md"
    "agent-skills.instructions.md"
    "agents.instructions.md"
    "context-engineering.instructions.md"

    # ── Java / Spring Boot ────────────────────
    "springboot.instructions.md"                   # Spring Boot conventions
    "java-mcp-server.instructions.md"              # Java MCP server patterns
    "java-11-to-java-17-upgrade.instructions.md"  # Java upgrade guidance
    "java-17-to-java-21-upgrade.instructions.md"  # Java upgrade guidance
    "java-21-to-java-25-upgrade.instructions.md"  # Java upgrade guidance
    "springboot-4-migration.instructions.md"       # Spring Boot 4 migration
    "quarkus.instructions.md"                       # Quarkus alternative framework

    # ── Architecture & Design ─────────────────
    "object-calisthenics.instructions.md"          # OO design discipline
    "oop-design-patterns.instructions.md"           # OOP patterns
    "performance-optimization.instructions.md"     # Performance tuning
    "spec-driven-workflow-v1.instructions.md"       # Spec-first development

    # ── Code Review & Quality ─────────────────
    "code-review-generic.instructions.md"
    "self-explanatory-code-commenting.instructions.md" # Code commenting

    # ── Infrastructure & CI/CD ────────────────
    "containerization-docker-best-practices.instructions.md"
    "github-actions-ci-cd-best-practices.instructions.md"
    "kubernetes-deployment-best-practices.instructions.md"
    "kubernetes-manifests.instructions.md"         # K8s manifest patterns
    "devops-core-principles.instructions.md"       # DevOps principles

    # ── Security ─────────────────────────────
    "security-and-owasp.instructions.md"

    # ── Testing ───────────────────────────────
    "playwright-dotnet.instructions.md"            # E2E test patterns
    "playwright-java.instructions.md"              # Playwright Java patterns (if available)
    "task-implementation.instructions.md"          # Task-driven implementation
)

# ─────────────────────────────────────────────
# Workflows to copy
# ─────────────────────────────────────────────
COPY_WORKFLOWS=(
    "daily-issues-report.md"
    "relevance-check.md"                    # Relevance check workflow
    "relevance-summary.md"                  # Relevance summary workflow
)

# ─────────────────────────────────────────────
# Helper: copy_items <src_subdir> <dest_subdir> <items_array>
# ─────────────────────────────────────────────
copy_items() {
    local src_subdir="$1"
    local dest_subdir="$2"
    shift 2
    local items=("$@")

    local dest_path="$DEST_DIR/$dest_subdir"
    local mirror_path="$GITHUB_MIRROR/$dest_subdir"
    local gemini_path="$GEMINI_MIRROR/$dest_subdir"
    mkdir -p "$dest_path" "$mirror_path" "$gemini_path"

    local copied=0 skipped=0 notfound=0

    for item in "${items[@]}"; do
        local dest_item="$dest_path/$item"
        local mirror_item="$mirror_path/$item"
        local gemini_item="$gemini_path/$item"
        local source_item=""

        # Search source dirs
        for src_dir in "${SOURCE_DIRS[@]}"; do
            local candidate="$src_dir/$src_subdir/$item"
            if [[ -e "$candidate" ]]; then
                source_item="$candidate"
                break
            fi
            # Also try without subdir (e.g. skills/ at root level)
            local candidate2="$src_dir/$item"
            if [[ -e "$candidate2" ]]; then
                source_item="$candidate2"
                break
            fi
        done

        if [[ -z "$source_item" ]]; then
            echo "  ✗ Not found: $item"
            ((notfound++))
            continue
        fi

        if [[ -e "$dest_item" && "$FORCE" == false ]]; then
            echo "  ⊘ Skip:     $item"
            ((skipped++))
            continue
        fi

        # Remove if forcing
        [[ -e "$dest_item" && "$FORCE" == true ]] && rm -rf "$dest_item"
        [[ -e "$mirror_item" && "$FORCE" == true ]] && rm -rf "$mirror_item"
        [[ -e "$gemini_item" && "$FORCE" == true ]] && rm -rf "$gemini_item"

        cp -r "$source_item" "$dest_item"
        cp -r "$source_item" "$mirror_item"
        cp -r "$source_item" "$gemini_item"
        echo "  ✓ Copied:   $item"
        ((copied++))
    done

    echo "  → Copied: $copied | Skipped: $skipped | Not found: $notfound"
    echo ""
}

# ─────────────────────────────────────────────
# Check at least one source dir exists
# ─────────────────────────────────────────────
found_source=false
for src_dir in "${SOURCE_DIRS[@]}"; do
    if [[ -d "$src_dir" ]]; then
        found_source=true
        break
    fi
done

if [[ "$found_source" == false ]]; then
    echo "Error: No source directories found:"
    for src_dir in "${SOURCE_DIRS[@]}"; do echo "  - $src_dir"; done
    exit 1
fi

echo "=================================================="
echo "  Agent Sync — source → $DEST_DIR"
echo "  Mirror → $GITHUB_MIRROR"
echo "  Mirror → $GEMINI_MIRROR"
echo "  Force: $FORCE"
echo "=================================================="
echo ""

echo "📦 SKILLS → skills/"
copy_items "skills" "skills" "${COPY_SKILLS[@]}"

echo "🤖 AGENTS → agents/"
copy_items "agents" "agents" "${COPY_AGENTS[@]}"

echo "📋 INSTRUCTIONS → instructions/"
copy_items "instructions" "instructions" "${COPY_INSTRUCTIONS[@]}"

echo "⚙️  WORKFLOWS → workflows/"
copy_items "workflows" "workflows" "${COPY_WORKFLOWS[@]}"

echo "=================================================="
echo "Sync complete!"
echo "=================================================="
