
# NestJS Conventions

## Modules
- one feature per module
- keep providers local unless shared intentionally
- export only what is needed

## Controllers
- thin controllers
- no business logic
- use DTOs and services

## Services
- contain business logic
- stay reusable
- stay testable

## Common
- reuse constants
- use enums for repeated states
- use typed config
- keep errors centralized
