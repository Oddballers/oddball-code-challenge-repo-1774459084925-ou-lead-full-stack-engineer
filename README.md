# oddball-code-challenge-repo-1774459084925-ou-lead-full-stack-engineer

# Coding Challenge: Lead Full Stack Engineer

## Problem Description
Samuel, this coding challenge is designed for a **Lead Full Stack Engineer** position and is intended to be completed at a **senior level** within **90 minutes**.

You will build a small full-stack feature using a **Node.js + TypeScript backend**, a **React frontend**, and a lightweight **PostgreSQL database** running in Docker. The project is intentionally minimal in setup so you can focus on architecture, implementation quality, API design, and user experience.

Your task is to complete a simple "Team Directory" application. The backend should expose employee data from the database and support filtering. The frontend should display the list and allow searching by name or role. The app should run with a **single command**.

This challenge reflects the expectations of a Lead Full Stack Engineer by assessing how you structure code, balance frontend and backend concerns, make pragmatic implementation choices, and communicate clearly through your code.

## Requirements

### Core Requirements
1. Complete the backend API in `backend/src/server.ts`.
2. Complete the frontend UI in `frontend/src/main.tsx`.
3. Ensure the application runs with a **single command** using the provided `docker-compose.yml`.
4. Use the provided PostgreSQL service and seeded sample data.
5. Keep setup minimal and avoid adding unnecessary complexity.

### Backend Requirements
- Implement `GET /api/health` returning a simple health payload.
- Implement `GET /api/employees` returning all employees.
- Support optional query params:
  - `search`: filter by employee name or role
  - `department`: filter by department
- Return JSON in a clean, consistent format.
- Handle errors gracefully.
- Keep the backend in TypeScript.

### Frontend Requirements
- Render a page with:
  - Title/header
  - Search input
  - Department filter dropdown
  - Employee list/table
- Fetch data from the backend API.
- Allow users to filter results using search and department.
- Show loading and error states.
- Keep the frontend implementation simple and readable.

### Optional Enhancements
If you finish early, you may add one of the following:
- Basic sorting on the frontend
- Simple detail panel for a selected employee
- Improved styling while keeping dependencies minimal

## Technical Specifications

### Stack
- Backend: Node.js, TypeScript, Express
- Frontend: React, TypeScript, Vite
- Database: PostgreSQL
- Orchestration: Docker Compose

### Provided Starter Files
The following starter files are included and should be used as your starting point:
- `docker-compose.yml`
- `backend/package.json`
- `backend/tsconfig.json`
- `backend/src/server.ts`
- `frontend/package.json`

You may add files as needed to complete the solution, such as:
- `frontend/index.html`
- `frontend/src/main.tsx`
- additional backend utility files
- database initialization files

### Expected Runtime
The full application should be runnable with:
- `docker compose up --build`

### API/Data Notes
Use a PostgreSQL table named `employees` with sample data similar to:
- id
- name
- role
- department
- location

You should initialize the database in a pragmatic way that keeps the project easy to run and review.

## Evaluation Criteria
Your submission will be evaluated on:

### Full-Stack Implementation
- Correctness of backend API behavior
- Correctness of frontend data fetching and rendering
- Quality of integration between frontend, backend, and database

### Code Quality
- Clear structure and naming
- Readable, maintainable TypeScript code
- Appropriate error handling
- Sensible separation of concerns

### Senior-Level Judgment
- Pragmatic scoping for a 90-minute exercise
- Good tradeoff decisions
- Clear, production-aware thinking without overengineering
- Ability to deliver a polished, working vertical slice quickly

### User Experience
- Functional filtering experience
- Clear loading/error handling
- Simple but effective UI

### Operability
- Single-command startup
- Minimal setup friction
- Reasonable local developer experience

## Submission Instructions
1. Complete the implementation using the provided starter files.
2. Add any additional files needed to make the app fully runnable.
3. Ensure the project starts with a single command.
4. Submit your completed project as a repository or zip file.
5. Include a short note describing:
   - what you completed
   - any tradeoffs you made
   - anything you would improve with more time
