Personal Learning Pathway using AI-Based Student Profile - Project Report

Executive Summary
This project delivers an AI-enabled Learning Management System (LMS) named Personal Learning Pathway. The platform personalizes learning for each student by combining assessment data, profile data, and adaptive content recommendations. Instead of showing the same learning path to every learner, the system builds an AI-based student profile and recommends videos, assignments, mock tests, and study plans according to student performance.

The core journey of the platform is:
1. Student searches/selects a course.
2. Student takes a diagnostic quiz.
3. System analyzes score, strengths, and weak areas.
4. AI profile is generated (easy/medium/high learning level and focus areas).
5. Personalized videos and level-based tasks are suggested.
6. Weekly plan and exam timetable are generated for disciplined preparation.

The system is implemented as a full-stack web application with:
- Frontend: React + Tailwind CSS
- Backend: Node.js + Express
- Database: MariaDB/MySQL
- Security: JWT authentication and role-based authorization
- Real-time: Socket.IO notifications
- AI/NLP modules for recommendation and planning

The project demonstrates practical application of software engineering lifecycle practices: planning, estimation, risk analysis, quality assurance, design, implementation, testing, and maintenance.

------------------------------------------------------------------------------
Part 1: Project Initiation (15 marks)
------------------------------------------------------------------------------

1.1 Project Proposal (5 marks)

Project Title
Personal Learning Pathway using AI-Based Student Profile

Client
Academic institution / college-level LMS project deployment

Project Duration
16 weeks (4 months)

Budget
$0 (student project using open-source technologies)

Problem Statement
Traditional LMS platforms are content-centric but not learner-centric. Students with different preparation levels receive the same learning material, which reduces engagement and outcomes. There is a need for an adaptive platform that identifies learner level and recommends suitable learning pathways.

Client Requirements
The client requires an LMS that provides:
1. Multi-role access: Student, Instructor, Admin.
2. Personalized learning pathways based on quiz performance.
3. AI-generated student learning profile (strengths, focus areas, level).
4. Adaptive recommendations:
   - Video recommendations by learning level.
   - Assignment recommendations.
   - Mock tests and schedule.
5. Course and quiz management for instructors.
6. Gradebook and analytics visibility.
7. Notification system for important learning events.
8. Responsive web UI for desktop and mobile users.

Primary Objectives
1. Build a usable LMS for personalized learning.
2. Generate AI-based student profile after assessment.
3. Deliver level-wise learning recommendations.
4. Improve student consistency using timetable and weekly planning.
5. Keep architecture modular and scalable for future enhancements.

Secondary Objectives
1. Add discussion and communication workflows.
2. Support quiz and assignment lifecycle automation.
3. Provide a foundation for future advanced AI mentoring features.

Scope
In Scope:
1. User authentication and authorization.
2. Course management and enrollment.
3. Diagnostic and regular quizzes.
4. AI-based profile and personalized recommendations.
5. Assignments, mock tests, and study plan generation.
6. Reporting dashboards and gradebook integration.
7. Real-time notification support.

Out of Scope (Phase 1):
1. Native mobile apps.
2. Full multilingual localization.
3. Third-party payment gateway integration.
4. External institutional SSO integration.

1.2 Cost and Time Estimation (10 marks)

Estimation Method 1: COCOMO (high-level)
Assumptions:
1. Estimated KLOC: 28 KLOC
2. Team size: 4
3. Organic mode project

Indicative Effort:
Effort (PM) = 2.4 x (KLOC)^1.05
Effort approx 72 person-months (theoretical model estimate)

Estimation Method 2: Feature-Based Estimation
Major modules:
1. Authentication and RBAC
2. Course + Content Management
3. Quiz and Assessment Engine
4. AI Profile + Recommendation Engine
5. Assignment and Mock Test Engine
6. Scheduling + Timetable Module
7. Analytics + Reporting

Feature effort estimate (team-adjusted):
1. Planning and setup: 2 weeks
2. Backend core modules: 6 weeks
3. Frontend core modules: 4 weeks
4. AI personalization and integration: 2 weeks
5. Testing and stabilization: 2 weeks
Total = 16 weeks

Estimation Method 3: Story Point Velocity
1. Total backlog: approx 260 story points
2. Team velocity: approx 32-35 SP per sprint (2 weeks)
3. Required sprints: 8
4. Duration: 8 x 2 weeks = 16 weeks

Final Time Baseline
Planned timeline: 16 weeks
Actual team execution model: Agile sprint-based milestones

Final Cost Baseline
Direct budget: $0 (student implementation)
Equivalent development effort value: medium-scale web product

------------------------------------------------------------------------------
Part 2: Project Planning (10 marks)
------------------------------------------------------------------------------

2.1 Work Breakdown Structure (WBS) (5 marks)

Level 1
Personal Learning Pathway System

Level 2
1. Project Management
2. Requirements and Analysis
3. Architecture and Design
4. Backend Development
5. Frontend Development
6. AI Personalization Development
7. Integration and Testing
8. Deployment and Documentation

Level 3 (Key Tasks)
1. PM
   - Sprint planning, review, retrospective
   - Milestone tracking
2. Requirements
   - User journey definition
   - Functional/non-functional specification
3. Design
   - Data model and ER structure
   - API contract definition
   - UI wireframes
4. Backend
   - Auth and user profile APIs
   - Course, quiz, assignment, gradebook APIs
   - AI route orchestration and recommendation hooks
5. Frontend
   - Auth pages, dashboard, course pages
   - Quiz attempt and result pages
   - Personalized recommendation views
6. AI Modules
   - Learning profile analysis
   - Recommendation prioritization
   - Weekly study and exam timetable generation
7. Testing
   - Unit, integration, API validation, UAT
8. Documentation
   - Final report and operation guide

2.2 Project Schedule Overview (5 marks)

Sprint Timeline
1. Sprint 1 (Week 1-2): Setup + auth + initial schema
2. Sprint 2 (Week 3-4): Course and enrollment modules
3. Sprint 3 (Week 5-6): Quiz engine + attempts + grading
4. Sprint 4 (Week 7-8): Frontend dashboard and quiz flow
5. Sprint 5 (Week 9-10): AI profile + recommendation modules
6. Sprint 6 (Week 11-12): Assignments, mock tests, planning
7. Sprint 7 (Week 13-14): Integration, bug fixing, UX polish
8. Sprint 8 (Week 15-16): Final QA, documentation, demo

Milestones
1. M1: Core auth and course modules done
2. M2: Quiz lifecycle complete
3. M3: AI-based profile and personalized path integrated
4. M4: Test completion and final report delivery

------------------------------------------------------------------------------
Part 3: Risk Management (5 marks)
------------------------------------------------------------------------------

3.1 Risk Register

Risk 1: Database startup or connection instability
Probability: Medium
Impact: High
Mitigation:
1. Local DB health checks
2. Recovery and retry logic
3. Startup scripts with dependency order

Risk 2: AI recommendation inconsistency
Probability: Medium
Impact: Medium
Mitigation:
1. Rule-based fallback recommendations
2. Default level-wise content mapping
3. Logging and validation of generated plans

Risk 3: Scope creep due feature expansion
Probability: High
Impact: Medium
Mitigation:
1. Sprint backlog freeze per iteration
2. Prioritization: must-have vs nice-to-have
3. Change approval by team lead

Risk 4: Performance bottlenecks under load
Probability: Medium
Impact: Medium
Mitigation:
1. Query optimization
2. Pagination strategy
3. Caching opportunities in future phases

Risk 5: Security and credential leakage
Probability: Medium
Impact: High
Mitigation:
1. Environment variables
2. Secret rotation policy
3. Access control and token expiry handling

3.2 Risk Response Plan
1. Daily risk review in standup.
2. Weekly risk register updates.
3. Immediate hotfix path for high-impact incidents.

------------------------------------------------------------------------------
Part 4: Project Quality Assurance (10 marks)
------------------------------------------------------------------------------

4.1 Quality Objectives
1. Functional correctness of learning flow.
2. Accurate role-based access control.
3. Reliable quiz submission and result generation.
4. Stable personalized recommendation generation.
5. Usable and responsive UI for student workflows.

4.2 Quality Standards
1. API response consistency (`status`, `message`, `data`).
2. Input validation for all auth and content operations.
3. Consistent coding style and modular folder structure.
4. Regression checks for login, registration, quiz, recommendations.

4.3 QA Activities
1. Static code checks and syntax validation.
2. API-level testing for auth and quiz workflows.
3. Frontend smoke tests for login and result pages.
4. End-to-end manual flow validation:
   - Register
   - Login
   - Attempt quiz
   - View personalized results

4.4 Acceptance Criteria
1. User can register and login successfully.
2. Student can attempt quiz and submit answers.
3. AI profile appears in quiz result output.
4. Personalized videos and tasks are visible.
5. Frontend and backend health endpoints return success.

------------------------------------------------------------------------------
Part 5: Design (5 marks)
------------------------------------------------------------------------------

5.1 System Architecture
Architecture style: Layered client-server

Layers
1. Presentation Layer (React frontend)
2. API Layer (Express controllers/routes)
3. Service/Logic Layer (profile and recommendation utilities)
4. Data Layer (MariaDB schema + query helpers)

5.2 Core Design Flow
Student Personalization Flow:
1. Student selects/starts quiz.
2. Answers are evaluated and score is calculated.
3. AI profile is generated:
   - learning_level
   - focus_areas
   - strengths
4. Recommendation engine selects/generates:
   - topic-related videos
   - assignments
   - mock tests
   - weekly study plan
   - exam timetable

5.3 Database Design Summary
Major entities include:
1. users, student_profiles, instructor_profiles
2. courses, course_modules, course_materials
3. quizzes, quiz_questions, quiz_attempts, quiz_answers
4. assignments, submissions, gradebook
5. notifications, analytics, schedules

5.4 UI Design Summary
Student-facing screens:
1. Register/Login
2. Course list and quiz access
3. Quiz attempt page
4. Quiz results with personalized pathway
5. Study plan and mock test view

------------------------------------------------------------------------------
Part 6: Implementation (5 marks)
------------------------------------------------------------------------------

6.1 Technology Stack

Frontend
1. React 18
2. React Router
3. Axios
4. Tailwind CSS
5. Socket.IO Client

Backend
1. Node.js
2. Express.js
3. mysql2
4. JWT auth
5. express-validator
6. Socket.IO

AI and Recommendation Layer
1. Rule-based learning profile derivation
2. NLP utility support (sentiment/keyword/plagiarism features)
3. OpenAI-based optional learning plan generation with fallback mode
4. Topic-related video recommendation strategy

6.2 Key Implemented Modules
1. Authentication and token-based session flow
2. Role-based protected routes
3. Course, quiz, and assignment lifecycle
4. Personalized quiz result pipeline
5. Weekly and exam plan generation
6. Admin/instructor analytics-related endpoints

6.3 Deployment/Run Scripts
1. `start-db-local.cmd`
2. `start-lms.cmd`
3. `keep-lms-running.ps1` for watchdog mode

------------------------------------------------------------------------------
Part 7: Testing (30 marks)
------------------------------------------------------------------------------

7.1 Testing Strategy
Testing was conducted at four levels:
1. Unit testing
2. API integration testing
3. UI and workflow testing
4. User acceptance testing (UAT)

7.2 Test Types and Coverage

Unit Tests
1. Auth flow helpers
2. Validation and utility functions
3. Frontend page behavior checks

Integration Tests
1. Register -> Login -> Profile access
2. Quiz attempt -> Submission -> Result generation
3. Recommendation payload integrity

System Tests
1. Backend health endpoint
2. Frontend startup and route access
3. Database connectivity and query execution

UAT Scenarios
1. New student registration and first login
2. Quiz completion and personalized results visibility
3. Study plan usability and clarity

7.3 Sample Test Cases

TC-01: Login Success
Precondition: Valid student user exists
Input: Valid email/password
Expected: HTTP 200 and token payload
Result: Pass

TC-02: Quiz Submission
Precondition: Active quiz attempt
Input: Answer set
Expected: Score computed and attempt marked submitted
Result: Pass

TC-03: Personalized Output
Precondition: Quiz submitted
Input: Result fetch API call
Expected: AI profile + recommended videos + plan sections
Result: Pass

TC-04: Frontend-Backend Connection
Precondition: Services running
Input: App open at localhost
Expected: No connection-refused errors
Result: Pass after startup order stabilization

7.4 Defect Summary and Fixes
1. Intermittent login failures due service startup order.
   Fix: startup scripts + health checks + retry path.
2. Recommendation fallback gaps.
   Fix: deterministic fallback recommendation set.
3. Session handling edge cases.
   Fix: token refresh and protected-route handling improvements.

------------------------------------------------------------------------------
Part 8: Maintenance (10 marks)
------------------------------------------------------------------------------

8.1 Maintenance Strategy
1. Corrective maintenance for production bugs.
2. Adaptive maintenance for syllabus changes and new exam patterns.
3. Perfective maintenance for UX and recommendation quality improvements.

8.2 Operational Checklist
1. Daily health checks for DB/backend/frontend.
2. Weekly backup verification for database snapshots.
3. Monthly dependency update and security patch review.
4. Log review for failed API requests and timeout patterns.

8.3 Future Roadmap
1. Student mentor chatbot (phase-2 configurable module).
2. Better recommendation explainability.
3. Multi-language support.
4. Native mobile app extension.
5. Institution-level dashboard and advanced analytics.

------------------------------------------------------------------------------
Part 9: Roles and Responsibilities (5 marks)
------------------------------------------------------------------------------

Project Team Structure
1. Project Lead
   - Sprint planning, scope management, final integration
2. Backend Developer
   - API development, DB integration, auth/security
3. Frontend Developer
   - UI components, workflow implementation, responsive design
4. QA and Documentation Lead
   - Test planning, defect tracking, final report and release notes

RACI Summary
1. Requirements: Lead (A), all members (R/C)
2. Architecture: Lead + Backend (A/R), Frontend (C)
3. Implementation: Backend/Frontend developers (R), Lead (A)
4. Testing: QA lead (R), all members (C)
5. Documentation: QA lead (R), Lead (A)

------------------------------------------------------------------------------
Part 10: References (5 marks)
------------------------------------------------------------------------------

Technical References
1. React Documentation: https://react.dev/
2. Express Documentation: https://expressjs.com/
3. Node.js Documentation: https://nodejs.org/docs/
4. MariaDB Documentation: https://mariadb.com/kb/
5. Socket.IO Documentation: https://socket.io/docs/
6. JWT Introduction: https://jwt.io/introduction
7. Tailwind CSS Docs: https://tailwindcss.com/docs

Engineering References
1. COCOMO model reference material
2. Agile sprint planning templates
3. OWASP secure coding guidelines
4. WCAG accessibility recommendations

------------------------------------------------------------------------------
Conclusion
------------------------------------------------------------------------------

The Personal Learning Pathway using AI-Based Student Profile project demonstrates how adaptive learning can be practically integrated into an LMS. The platform successfully moves from one-size-fits-all learning to student-specific pathways driven by quiz performance and profile analytics.

Key achievements:
1. Working full-stack LMS foundation.
2. AI-based student profile generation and pathway personalization.
3. End-to-end flow from assessment to adaptive recommendations.
4. Practical study planning outputs (weekly plan, mock tests, timetable).
5. Stable operational scripts for local execution and demonstrations.

This project provides a strong academic and technical foundation for future improvements in intelligent education platforms and personalized digital learning systems.

