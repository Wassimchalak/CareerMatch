
# CareerMatch — AI-Assisted Job Search and Application Preparation


## About the Project

CareerMatch is an AI-assisted job-matching platform developed as an individual final-year project at the Lebanese American University.

The platform helps job seekers discover relevant opportunities, understand how their qualifications match job requirements, and prepare professional application documents.

Instead of switching between multiple platforms for job searching, CV improvement, and interview preparation, users can access these features through a single application.

CareerMatch combines a React frontend, an ASP.NET Core backend, a SQL Server database, and AI-powered services to provide a practical job-search experience.

## Main Features

### User Authentication
- User registration and login
- JWT-based authentication
- Secure password hashing using BCrypt
- Password recovery through email

### CV Upload and Analysis
- Upload a PDF CV
- Extract professional information and skills
- Identify the candidate's primary professional role
- Store CV information for future matching

### Job Search
- Search for jobs by role, country, and city
- Filter by employment type and work mode
- Retrieve job listings using Bebity through Apify
- Access external job postings
- Save interesting jobs for later review

### AI-Powered Job Matching
- Compare candidate qualifications with job requirements
- Generate a job-match score
- Explain why a job matches the candidate's profile
- Identify relevant qualifications and missing skills
- Provide recommendations for improving applications
- Display best matches using a configurable score threshold

The match score is an AI-assisted compatibility estimate, not a guarantee of employment or hiring success.

### Application Tracking
- Track job applications
- Review previously selected opportunities
- Manage saved jobs

### CV Refinement
- Refine an existing CV for a selected job
- Improve wording, grammar, organization, and readability
- Emphasize existing qualifications relevant to the position
- Generate the refined CV in English
- Preserve factual accuracy without inventing skills or experience

### Cover Letter Generation
- Generate a professional cover letter for a target job
- Use the candidate's existing qualifications
- Align the letter with the position's requirements

### Interview Preparation
- Generate job-specific interview questions
- Include technical and practical questions
- Download interview preparation materials as PDF documents

## Technology Stack

| Component | Technology |
|---|---|
| Frontend | React, TypeScript, HTML, CSS |
| Backend | C#, ASP.NET Core Web API |
| Database | Microsoft SQL Server |
| Data Access | Dapper |
| Artificial Intelligence | OpenAI API |
| Job Listings | Bebity through Apify |
| Authentication | JWT, BCrypt |
| Email Services | Resend |
| PDF Text Extraction | PdfPig |
| PDF Generation | QuestPDF |
| API Testing | Swagger |
| Version Control | Git and GitHub |

JSearch was explored during earlier development. The later implementation uses Bebity through Apify for job retrieval.

## System Architecture

CareerMatch follows a layered architecture consisting of three main components.

### Frontend

The React and TypeScript interface allows users to interact with the platform, upload CVs, search for jobs, view matching results, and generate documents.

### Backend

The ASP.NET Core Web API manages authentication, business logic, CV processing, job retrieval, AI requests, and document generation.

Controllers handle incoming HTTP requests, while services implement the main application functionality.

### Database

SQL Server stores user accounts, CVs, extracted skills, job information, match results, saved jobs, applications, and generated documents.

Dapper is used for database operations.

## AI Matching and Performance

CareerMatch uses the OpenAI API to evaluate the relationship between a candidate's qualifications and job requirements.

To improve performance, the system includes:

- Batch processing of job-match requests
- Reuse of matching results when the underlying CV and job description have not changed
- Hash-based detection of CV and job-description changes
- Job-search caching
- Duplicate job filtering

These mechanisms reduce unnecessary external requests and improve response times.

AI-generated scores are intended to support job-search decisions. They have not been independently validated as predictions of hiring outcomes.

## Getting Started

### Prerequisites

Before running the application, install:

- .NET SDK compatible with the backend project
- Node.js and npm
- Microsoft SQL Server
- Git
- Visual Studio or Visual Studio Code

API credentials may also be required for OpenAI, Apify/Bebity, and Resend functionality.

### Clone the Repository

```bash
git clone https://github.com/Wassimchalak/CareerMatch.git
cd CareerMatch
```

### Run the Backend

```bash
dotnet restore CareerMatch.API/CareerMatch.API.csproj
dotnet run --project CareerMatch.API
```

Configure the SQL Server connection string, JWT signing key, and required API credentials before running the backend.

Keep sensitive credentials outside version control.

### Run the Frontend

Open another terminal:

```bash
cd CareerMatch.Frontend
npm ci
npm run dev
```

Follow the local address displayed in the terminal to open the application.

## Testing and Validation

CareerMatch was evaluated through manual API testing, interface testing, and automated tests.

The documented automated test suite contains **29 tests**, divided into:

| Test Category | Number of Tests |
|---|---:|
| Unit Tests | 14 |
| ASP.NET Core HTTP Integration Tests | 9 |
| SQL Server Integration Tests | 6 |
| **Total** | **29** |

The unit tests examine isolated application behavior.

The HTTP integration tests exercise the ASP.NET Core request pipeline using controlled test dependencies.

The SQL integration tests execute real database operations against a disposable SQL Server test environment.

External calls to OpenAI, Bebity/Apify, and Resend were simulated or excluded from the automated tests. Therefore, the 29 passing tests do not establish successful live integration with those services.

Manual testing through Swagger and the application interface was also used during development.

### Automated Test Evidence

A documented successful GitHub Actions run is available here:

https://github.com/Wassimchalak/CareerMatch/actions/runs/45021712378

The automated tests and additional security improvements were developed in:

https://github.com/Wassimchalak/CareerMatch/pull/1

The tested branch and the deployed version should be verified separately. A successful test run on one branch does not automatically mean those changes are included in the deployed application.

## Security

CareerMatch includes several security measures:

- JWT-based authentication
- BCrypt password hashing
- Protected API endpoints
- Server-side validation
- Controlled database access
- Secure handling of configuration values
- User-specific access restrictions

Additional security improvements were implemented in the quality-improvement branch and should be verified in the final submitted version.

## Challenges and Solutions

Several challenges were encountered during development.

### Job Data Availability

Finding a reliable source of job listings across different countries was challenging.

The implementation evolved from an earlier job-search provider to Bebity through Apify.

### AI Response Time

Processing job descriptions individually could significantly increase response times.

Batch requests and caching were introduced to reduce repeated processing.

### Matching Accuracy

A job-matching system must avoid inventing candidate qualifications or exaggerating experience.

The matching and CV-refinement instructions were designed to rely on information supported by the candidate's existing CV.

### Document Processing

Extracting meaningful information from different PDF CV formats required additional processing and validation.

### Frontend Integration

Connecting the React interface to backend authentication, job-search, matching, and document-generation services required careful API integration and testing.

### Deployment

Deployment introduced additional considerations involving database connectivity, environment configuration, external services, and security.

## Current Limitations

CareerMatch has several limitations that may be addressed in future development:

- AI match scores have not been independently calibrated against recruiter evaluations.
- External AI and job-provider services can experience latency, rate limits, or availability problems.
- Complex PDF layouts may affect text extraction.
- Arabic and right-to-left CV processing are not supported reliably throughout the complete workflow.
- English is the intended output language for refined CVs.
- Job availability depends on external listing providers.
- Automated tests do not currently perform live OpenAI, Bebity, or Resend requests.
- Application tracking does not confirm that an external employer received an application.

## Future Improvements

Possible future enhancements include:

- Expanding job-provider coverage
- Improving multilingual CV processing
- Evaluating matching accuracy against human judgments
- Adding more automated end-to-end tests
- Improving application analytics
- Enhancing the user interface and mobile responsiveness
- Expanding recruiter-side functionality
CareerMatch was developed to explore the practical integration of full-stack web development, relational databases, external APIs, and artificial intelligence in a job-search application.
