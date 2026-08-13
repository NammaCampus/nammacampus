# Architecture Decisions (ADR)

## ADR 001: Use of Flutter for Cross-Platform Development
- **Status**: Accepted
- **Context**: Need to target both Android and iOS students with a single codebase.
- **Decision**: Use Flutter due to high performance and rapid UI development.

## ADR 002: Firebase as Primary Backend
- **Status**: Accepted
- **Context**: Need a scalable, serverless backend for Auth, Database, and Storage.
- **Decision**: Firebase provides seamless integration with Flutter and handles authentication/security rules effectively.

## ADR 003: Riverpod for State Management
- **Status**: Accepted
- **Context**: Need a robust, compile-safe way to manage global state and dependency injection.
- **Decision**: Riverpod (with Code Gen) reduces boilerplate and prevents common provider errors.

## ADR 004: StatefulShellRoute for Bottom Navigation
- **Status**: Accepted
- **Context**: Users expect the Home and Profile tabs to keep their state when switching.
- **Decision**: Use GoRouter's `StatefulShellRoute` to implement persistent navigation branches.

## ADR 005: DPDP Act Compliance (Consent Gate)
- **Status**: Accepted
- **Context**: Indian data protection laws require explicit consent before data collection.
- **Decision**: Implement a blocking `ConsentGateScreen` that must be cleared before the user can proceed to Login or Onboarding.

## ADR 006: Cloudflare R2 / CDN for PDF Streaming
- **Status**: Accepted
- **Context**: Firebase Storage can be slow for large PDFs in some regions.
- **Decision**: Use a CDN-backed URL (Cloudflare R2 style) for high-speed PDF streaming in the viewer.
