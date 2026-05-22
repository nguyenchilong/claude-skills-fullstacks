# AI Agent Skills

This repository contains a collection of "skills" that define enterprise-grade standards and best practices for various technology stacks. These skills are designed to be used by AI agents to ensure consistency, quality, and adherence to modern development practices when generating code and performing other development tasks.

## Available Skills

Below is a list of the currently available skills. Each skill provides a detailed set of rules, architectural guidelines, and best practices for the respective technology.

- [**DevOps**](./devops/SKILL.md): Standards for DevOps, MLOps, and AIOps, covering multi-cloud infrastructure, zero-downtime deployments, and automated scaling.
- [**FastAPI**](./fastapi/SKILL.md): Best practices for building high-performance APIs with FastAPI, including asynchronous programming, dependency injection, and data validation.
- [**Flutter**](./flutter/SKILL.md): Guidelines for building cross-platform applications with Flutter, focusing on layered architecture, state management, and enterprise-level features.
- [**Go (Gin)**](./go-gin/SKILL.md): Conventions for developing web applications and services with the Gin framework in Go, emphasizing performance and maintainability.
- [**Laravel**](./laravel/SKILL.md): Standards for building robust web applications with Laravel, covering MVC architecture, Eloquent ORM, and security.
- [**Lumen**](./lumen/SKILL.md): Best practices for creating lightweight and fast microservices with Lumen, Laravel's micro-framework.
- [**NestJS**](./nestjs/SKILL.md): Architectural patterns for building scalable and maintainable server-side applications with NestJS, leveraging TypeScript and modular design.
- [**React**](./react/SKILL.md): Enterprise standards for developing applications with React and React Native, including state management, component architecture, and performance optimization.
- [**Vue.js**](./vue/SKILL.md): Guidelines for building modern user interfaces with Vue.js, focusing on the Composition API, TypeScript, and API-driven development.

## Usage

To use these skills, simply clone this repository. There is no need for any complex installation or compression steps. The skills are designed to be lightweight and used directly by referencing their file paths.
By keeping the skills as plain Markdown files, they can be easily loaded and understood by AI models without incurring heavy processing overhead.

### Example

When interacting with an AI agent, you can instruct it to use a skill by providing the path to the corresponding `SKILL.md` file.
For example: "Scaffold a new feature module in the React application, following the standards defined in `./react/SKILL.md`."

