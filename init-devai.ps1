# ---------------------------------------------
# AI Software Dev Kit Folder Bootstrap Script
# Creates full structure under C:\Data\DevAI
# ---------------------------------------------

$root = "C:\Data\DevAI"

Write-Host "Creating AI Dev Kit at $root..."

# Root
New-Item -ItemType Directory -Force -Path $root | Out-Null

# Main folders
$folders = @(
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
    $path = Join-Path $root $folder
    New-Item -ItemType Directory -Force -Path $path | Out-Null
}

# Root claude.md placeholder
@"
# Claude Project Guide (Software Engineering)

This file will contain your global rules for Claude-assisted development.
"@ | Set-Content "$root\claude.md"

# Add placeholder README files to each major section
$readmeTargets = @(
    "prompts",
    "workflows",
    "templates",
    "examples"
)

foreach ($target in $readmeTargets) {
    $path = Join-Path $root $target
    @"
# $target

This folder contains reusable assets for AI-assisted software development.
"@ | Set-Content "$path\README.md"
}

# Template placeholders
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
# CLI Tool Template

This folder will contain scaffolding for command-line tools.
"@ | Set-Content "$root\templates\cli-tool\README.md"

Write-Host "AI Dev Kit folder structure created successfully!"
