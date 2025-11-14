# CLAUDE.md

> **Last Updated:** 2025-11-14
> **Repository:** xvictorxdart/claudeTest
> **Status:** Initial setup - Repository currently empty

## Purpose

This file serves as a comprehensive guide for AI assistants (particularly Claude) working with this codebase. It documents the project structure, development workflows, coding conventions, and important context that helps AI assistants make informed decisions when contributing to the project.

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Repository Structure](#repository-structure)
3. [Development Workflows](#development-workflows)
4. [Coding Conventions](#coding-conventions)
5. [Architecture and Design Patterns](#architecture-and-design-patterns)
6. [Testing Strategy](#testing-strategy)
7. [Key Files and Directories](#key-files-and-directories)
8. [Common Tasks and Commands](#common-tasks-and-commands)
9. [AI Assistant Guidelines](#ai-assistant-guidelines)
10. [Dependencies and Tools](#dependencies-and-tools)

---

## Project Overview

### Description
*To be filled: Brief description of what this project does, its purpose, and target audience.*

### Tech Stack
*To be filled: List of primary technologies, frameworks, and languages used.*

- **Language:** TBD
- **Framework:** TBD
- **Build Tool:** TBD
- **Package Manager:** TBD

### Project Goals
*To be filled: High-level goals and objectives of the project.*

---

## Repository Structure

```
claudeTest/
├── .git/                 # Git version control
└── CLAUDE.md            # This file
```

*Note: As the project grows, update this structure to reflect the actual directory layout.*

### Typical Structure (Template)
```
project/
├── src/                 # Source code
│   ├── components/      # Reusable components
│   ├── services/        # Business logic and services
│   ├── utils/          # Utility functions
│   └── index.js        # Entry point
├── tests/              # Test files
├── docs/               # Documentation
├── config/             # Configuration files
├── scripts/            # Build and utility scripts
├── .github/            # GitHub workflows and templates
├── package.json        # Dependencies and scripts
├── README.md           # User-facing documentation
└── CLAUDE.md          # This file
```

---

## Development Workflows

### Git Workflow

**Branch Naming Convention:**
- Feature branches: `feature/<description>` or `claude/<session-id>`
- Bug fixes: `fix/<issue-description>`
- Hotfixes: `hotfix/<description>`
- Main branches: `main` or `master`

**Commit Message Format:**
```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, missing semi-colons, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

**Example:**
```
feat(auth): add user login functionality

Implemented JWT-based authentication with refresh tokens.
Added login endpoint and middleware for protected routes.

Closes #123
```

### Pull Request Process

1. Create feature branch from main
2. Implement changes with clear, atomic commits
3. Write/update tests
4. Update documentation
5. Push to remote branch
6. Create pull request with:
   - Clear description of changes
   - Link to related issues
   - Screenshots/examples if applicable
   - Test plan
7. Address review feedback
8. Merge after approval

---

## Coding Conventions

### General Principles

1. **Readability First:** Code should be self-documenting with clear variable and function names
2. **DRY (Don't Repeat Yourself):** Extract common patterns into reusable functions
3. **SOLID Principles:** Follow object-oriented design principles
4. **Consistent Formatting:** Use project's linter/formatter configuration

### Naming Conventions

*To be filled based on project language and style guide.*

**Example (JavaScript/TypeScript):**
- Variables and functions: `camelCase`
- Classes and interfaces: `PascalCase`
- Constants: `UPPER_SNAKE_CASE`
- Private properties: `_prefixedCamelCase` or use `#privateField`
- Files: `kebab-case.js` or `PascalCase.tsx` for components

### Code Organization

- **Single Responsibility:** Each function/class should have one clear purpose
- **Small Functions:** Keep functions focused and under 50 lines when possible
- **Clear Separation:** Separate concerns (business logic, UI, data access)

### Comments and Documentation

- Use comments for "why" not "what"
- Document complex algorithms and business logic
- Keep JSDoc/docstring comments up to date
- Include examples in documentation for complex APIs

---

## Architecture and Design Patterns

*To be filled as architecture emerges.*

### Patterns in Use
- **MVC/MVVM/MVP:** TBD
- **Dependency Injection:** TBD
- **Observer/PubSub:** TBD
- **Factory/Builder:** TBD

### Key Architectural Decisions
*Document important architectural decisions and their rationale.*

---

## Testing Strategy

### Testing Levels

1. **Unit Tests:** Test individual functions and components in isolation
2. **Integration Tests:** Test interactions between components
3. **End-to-End Tests:** Test complete user workflows
4. **Performance Tests:** Benchmark critical paths

### Testing Tools
*To be filled.*

- Test Framework: TBD (Jest, Mocha, pytest, JUnit, etc.)
- Test Runner: TBD
- Coverage Tool: TBD
- Mocking Library: TBD

### Coverage Requirements
- Minimum coverage target: TBD (e.g., 80%)
- Critical paths require 100% coverage

### Running Tests
```bash
# To be filled with actual commands
npm test              # Run all tests
npm run test:unit     # Run unit tests
npm run test:integration  # Run integration tests
npm run test:coverage # Generate coverage report
```

---

## Key Files and Directories

*Update this section as the project grows.*

### Configuration Files
*List important configuration files and their purposes.*

### Entry Points
*Document main entry points for the application.*

### Critical Modules
*Highlight modules that are particularly important or sensitive.*

---

## Common Tasks and Commands

### Setup
```bash
# Initial setup
git clone <repository-url>
cd claudeTest
# Install dependencies (TBD)
```

### Development
```bash
# Start development server (TBD)
# Run linter (TBD)
# Run formatter (TBD)
```

### Build and Deploy
```bash
# Build for production (TBD)
# Deploy (TBD)
```

### Maintenance
```bash
# Update dependencies (TBD)
# Clean build artifacts (TBD)
```

---

## AI Assistant Guidelines

### General Principles

1. **Understand Before Changing:** Always read relevant code before making modifications
2. **Maintain Consistency:** Follow existing patterns and conventions in the codebase
3. **Test Changes:** Ensure changes don't break existing functionality
4. **Document Decisions:** Explain significant changes in commit messages and comments
5. **Ask When Uncertain:** Request clarification rather than making assumptions

### Code Modifications

**Before Making Changes:**
1. Read the affected files and related modules
2. Understand the current implementation and design patterns
3. Check for existing tests
4. Review recent commits for context

**When Writing Code:**
1. Follow the project's coding conventions
2. Match the existing code style
3. Add/update tests for new functionality
4. Update documentation as needed
5. Consider edge cases and error handling

**After Making Changes:**
1. Verify the code works as expected
2. Run tests and ensure they pass
3. Check for any introduced warnings or errors
4. Review the diff for unintended changes
5. Write clear commit messages

### Security Considerations

- Never commit sensitive data (API keys, passwords, credentials)
- Validate and sanitize all user inputs
- Be aware of common vulnerabilities:
  - SQL Injection
  - XSS (Cross-Site Scripting)
  - CSRF (Cross-Site Request Forgery)
  - Command Injection
  - Path Traversal
- Use parameterized queries for database operations
- Implement proper authentication and authorization
- Follow the principle of least privilege

### Performance Considerations

- Avoid unnecessary loops and nested iterations
- Use appropriate data structures
- Consider memory usage for large datasets
- Implement pagination for large result sets
- Cache expensive operations when appropriate
- Profile before optimizing

### Error Handling

- Implement comprehensive error handling
- Provide meaningful error messages
- Log errors appropriately
- Don't expose sensitive information in error messages
- Handle edge cases gracefully
- Fail fast and fail safely

### Communication

- Be concise and clear in explanations
- Provide context for technical decisions
- Highlight potential issues or trade-offs
- Suggest alternatives when appropriate
- Use code references with file:line format (e.g., `src/app.js:42`)

---

## Dependencies and Tools

### Required Tools
*To be filled as project develops.*

- **Runtime:** TBD (Node.js, Python, Java, etc.)
- **Package Manager:** TBD (npm, yarn, pip, maven, etc.)
- **Build Tool:** TBD (webpack, vite, gradle, etc.)

### Development Dependencies
*List key development dependencies.*

### Production Dependencies
*List key production dependencies.*

### Updating Dependencies

```bash
# Check for outdated packages (TBD)
# Update dependencies (TBD)
```

---

## Troubleshooting

### Common Issues

*To be filled as common issues are discovered.*

**Issue:** TBD
**Solution:** TBD

### Debug Commands

```bash
# Enable debug logging (TBD)
# Run in debug mode (TBD)
```

---

## Resources

### Documentation Links
- Project README: [README.md](README.md)
- API Documentation: TBD
- Architecture Diagrams: TBD

### External Resources
- Official Documentation: TBD
- Framework Guides: TBD
- Best Practices: TBD

---

## Contributing

### For Human Contributors
*Link to CONTRIBUTING.md if it exists, or add guidelines here.*

### For AI Assistants

When contributing to this codebase:

1. **Read this entire document** before making significant changes
2. **Use the TodoWrite tool** to plan and track multi-step tasks
3. **Follow the git workflow** described above with proper branch naming
4. **Test thoroughly** before committing
5. **Update this document** if you discover new patterns or conventions
6. **Commit frequently** with clear, descriptive messages
7. **Push to feature branches** following the naming convention `claude/<session-id>`

---

## Changelog

### 2025-11-14
- Initial CLAUDE.md created
- Repository initialized
- Template structure established

---

## Notes for Future Updates

As the codebase evolves, please update this document with:

- Actual project description and tech stack
- Real directory structure
- Specific coding conventions adopted
- Testing setup and commands
- Build and deployment processes
- Common pitfalls and solutions
- Performance optimization strategies
- Third-party integrations

**Keep this document current** - it's most valuable when it accurately reflects the actual state of the project.
