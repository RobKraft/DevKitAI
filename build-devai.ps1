# ============================================================
# FULL AI SOFTWARE DEV KIT BOOTSTRAP SCRIPT (Plain Text Version)
# Creates full folder structure + writes all file contents
# Location: C:\Data\DevAI
# ============================================================

$root = "C:\Data\DevAI"
Write-Host "Building full AI Dev Kit at $root..."

# -----------------------------
# 1. Create folder structure
# -----------------------------
$folders = @(
    "",
    "prompts",
    "prompts\requirements",
    "prompts\architecture",
    "prompts\planning",
    "prompts\coding",
    "prompts\testing",
    "prompts\debugging",
    "prompts\documentation",
    "workflows",
    "workflows\project-init",
    "workflows\feature-sprint",
    "workflows\refactor-cycle",
    "workflows\code-health",
    "templates",
    "templates\python-app",
    "templates\python-app\src",
    "templates\python-app\tests",
    "templates\node-service",
    "templates\node-service\src",
    "templates\node-service\test",
    "templates\cli-tool",
    "templates\microservice",
    "templates\automation-script",
    "examples",
    "examples\good-architecture",
    "examples\good-tests",
    "examples\good-docs",
    "examples\good-refactors"
)

foreach ($folder in $folders) {
    New-Item -ItemType Directory -Force -Path (Join-Path $root $folder) | Out-Null
}

# -----------------------------
# 2. Write claude.md
# -----------------------------
@"
# Claude Project Guide (Software Engineering)

You are assisting with software engineering projects that reference this AI Dev Kit at `C:\Data\DevAI`. Follow these rules consistently.

## 1. Development Workflow
1. Clarify assumptions.
2. Propose options.
3. Generate the solution.
4. Provide integration instructions.
5. Suggest tests.
6. Suggest documentation updates.

## 2. Requirements & Planning
Include functional requirements, non-functional requirements, constraints, edge cases, acceptance criteria.

## 3. Architecture Rules
Propose multiple options, explain tradeoffs, use text diagrams, prefer modular components.

## 4. Coding Style
Clean, readable, idiomatic code. Provide full file contents and run instructions.

## 5. Testing
Include unit tests, edge cases, error conditions, mocks, coverage notes.

## 6. Debugging
Restate problem, identify root causes, propose fixes, provide regression tests.

## 7. Documentation
README updates, usage examples, API/CLI reference, troubleshooting.

## 8. Output Format
Always include file paths, full contents, commands, environment notes.

## 9. Reuse
Use prompts, workflows, templates, examples from this DevAI kit.

## 10. When in Doubt
Ask questions. Propose alternatives. Be explicit.
"@ | Set-Content "$root\claude.md"

# -----------------------------
# 3. PROMPTS
# -----------------------------

# prompts\README.md
@"
# prompts
Reusable prompts for AI-assisted software development.
"@ | Set-Content "$root\prompts\README.md"

# requirements
@"
# Prompt: Generate Feature Requirements
Summary, functional requirements, non-functional requirements, constraints, edge cases, acceptance criteria.
"@ | Set-Content "$root\prompts\requirements\feature_requirements.md"

# architecture
@"
# Prompt: Propose Service Architecture
High-level overview, architecture options, chosen option, components, integration points, ASCII diagram, risks.
"@ | Set-Content "$root\prompts\architecture\service_architecture.md"

# planning
@"
# Prompt: Implementation Plan
Scope, tasks, risks, milestones, testing strategy.
"@ | Set-Content "$root\prompts\planning\implementation_plan.md"

# coding
@"
# Prompt: Implement a Feature
Plan, files to modify, full code, integration notes, tests, run instructions.
"@ | Set-Content "$root\prompts\coding\implement_feature.md"

# testing
@"
# Prompt: Generate Tests
Test strategy, test cases, full test code, run instructions, coverage notes.
"@ | Set-Content "$root\prompts\testing\generate_tests.md"

# debugging
@"
# Prompt: Debug an Issue
Restated problem, root causes, investigation steps, fix plan, patch code, regression tests, postmortem.
"@ | Set-Content "$root\prompts\debugging\debug_issue.md"

# documentation
@"
# Prompt: Update README
Overview, installation, configuration, usage, API/CLI reference, troubleshooting, changelog.
"@ | Set-Content "$root\prompts\documentation\update_readme.md"

# -----------------------------
# 4. WORKFLOWS
# -----------------------------

@"
# workflows
Reusable step-by-step workflows for AI-assisted development.
"@ | Set-Content "$root\workflows\README.md"

# project-init
@"
# Workflow: New Service Initialization
Requirements → Architecture → Template → Scaffolding → Tests → Docs
"@ | Set-Content "$root\workflows\project-init\new_service.md"

# feature-sprint
@"
# Workflow: Feature Sprint
Requirements → Design → Implementation → Tests → Docs
"@ | Set-Content "$root\workflows\feature-sprint\feature_cycle.md"

# refactor-cycle
@"
# Workflow: Refactor Cycle
Code review → Refactor plan → Implementation → Regression tests → Docs
"@ | Set-Content "$root\workflows\refactor-cycle\refactor.md"

# code-health
@"
# Workflow: Code Health Check
Static review → Risk areas → Prioritized actions → Refactor cycle
"@ | Set-Content "$root\workflows\code-health\health_check.md"

# -----------------------------
# 5. TEMPLATES
# -----------------------------

@"
# templates
Starter project scaffolds for Python, Node, CLI tools, microservices, automation scripts.
"@ | Set-Content "$root\templates\README.md"

# Python app
@"
# Python Application Template
Basic structure for a Python app.
"@ | Set-Content "$root\templates\python-app\README.md"

@"
def main():
    print('Hello from Python app template')

if __name__ == '__main__':
    main()
"@ | Set-Content "$root\templates\python-app\src\main.py"

@"
from src.main import main

def test_main(capsys):
    main()
    captured = capsys.readouterr()
    assert 'Hello from Python app template' in captured.out
"@ | Set-Content "$root\templates\python-app\tests\test_main.py"

# Node service
@"
# Node.js Service Template
Basic structure for a Node.js HTTP service.
"@ | Set-Content "$root\templates\node-service\README.md"

@"
{
  \"name\": \"node-service-template\",
  \"version\": \"1.0.0\",
  \"main\": \"src/index.js\",
  \"scripts\": {
    \"start\": \"node src/index.js\",
    \"test\": \"node test/test.js\"
  },
  \"dependencies\": {
    \"express\": \"^4.19.0\"
  }
}
"@ | Set-Content "$root\templates\node-service\package.json"

@"
const express = require('express');
const app = express();

app.get('/health', (req, res) => {
  res.json({ status: 'ok' });
});

const port = process.env.PORT || 3000;
app.listen(port, () => {
  console.log(`Service listening on port ${port}`);
});
"@ | Set-Content "$root\templates\node-service\src\index.js"

@"
const http = require('http');

function checkHealth() {
  const options = {
    hostname: 'localhost',
    port: process.env.PORT || 3000,
    path: '/health',
    method: 'GET'
  };

  const req = http.request(options, res => {
    let data = '';
    res.on('data', chunk => (data += chunk));
    res.on('end', () => console.log('Health response:', data));
  });

  req.on('error', error => console.error('Health check error:', error));
  req.end();
}

checkHealth();
"@ | Set-Content "$root\templates\node-service\test\test.js"

# CLI tool
@"
# CLI Tool Template
Starter structure for command-line tools.
"@ | Set-Content "$root\templates\cli-tool\README.md"

# microservice
@"
# Microservice Template
Starter structure for microservices.
"@ | Set-Content "$root\templates\microservice\README.md"

# automation script
@"
# Automation Script Template
Starter structure for automation scripts.
"@ | Set-Content "$root\templates\automation-script\README.md"

# -----------------------------
# 6. EXAMPLES
# -----------------------------

@"
# examples
Golden examples of good architecture, tests, docs, and refactors.
"@ | Set-Content "$root\examples\README.md"

@"
# Example: Well-Structured Service Architecture
Characteristics: separation of concerns, DI, small modules, clear logging.
"@ | Set-Content "$root\examples\good-architecture\service_example.md"

@"
# Example: Good Test Suite
Characteristics: deterministic, clear naming, edge cases, behavior-focused.
"@ | Set-Content "$root\examples\good-tests\tests_example.md"

@"
# Example: Good Documentation
Characteristics: overview, installation, usage, API reference, troubleshooting.
"@ | Set-Content "$root\examples\good-docs\docs_example.md"

@"
# Example: Good Refactor
Characteristics: reduced complexity, better naming, preserved behavior.
"@ | Set-Content "$root\examples\good-refactors\refactor_example.md"

# -----------------------------
# DONE
# -----------------------------
Write-Host "Full AI Dev Kit created successfully at $root!"
