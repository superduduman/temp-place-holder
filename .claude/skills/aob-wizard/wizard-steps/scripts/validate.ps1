# AOB Wizard Phase Validator — Windows PowerShell
#
# Usage:
#   .\validate.ps1                  Validate current phase
#   .\validate.ps1 -Phase 3         Validate a specific phase
#   .\validate.ps1 -All             Validate all completed phases
#   .\validate.ps1 -Status          Show project status summary
#
# Requires: PowerShell 5.1+ (ships with Windows 10/11)
# No external dependencies.

param(
    [int]$Phase = -1,
    [switch]$All,
    [switch]$Status
)

$ErrorActionPreference = "Continue"

# ── Locate project ──────────────────────────────────────────
function Find-ProjectState {
    $aobProjects = Join-Path $PSScriptRoot ".." ".." "aob-projects"
    if (-not (Test-Path $aobProjects)) { return $null }

    $stateFiles = Get-ChildItem -Path $aobProjects -Recurse -Filter "project-state.yaml" -ErrorAction SilentlyContinue
    if ($stateFiles.Count -eq 0) { return $null }
    if ($stateFiles.Count -eq 1) { return $stateFiles[0].FullName }

    # Multiple projects — pick the most recently modified
    return ($stateFiles | Sort-Object LastWriteTime -Descending | Select-Object -First 1).FullName
}

# ── Simple YAML parser (key: value only, no full YAML library needed) ──
function Read-SimpleYaml {
    param([string]$Path)
    $content = Get-Content $Path -Raw
    return $content
}

function Get-YamlValue {
    param([string]$Content, [string]$Key)
    if ($Content -match "(?m)^\s*${Key}:\s*`"?([^`"\r\n]+)`"?") {
        return $Matches[1].Trim()
    }
    return ""
}

# ── Color output helpers ────────────────────────────────────
function Write-Pass { param([string]$msg) Write-Host "  [PASS] $msg" -ForegroundColor Green }
function Write-Fail { param([string]$msg) Write-Host "  [FAIL] $msg" -ForegroundColor Red }
function Write-Warn { param([string]$msg) Write-Host "  [WARN] $msg" -ForegroundColor Yellow }
function Write-Info { param([string]$msg) Write-Host "  [INFO] $msg" -ForegroundColor Cyan }

# ── Phase validation rules ──────────────────────────────────
function Test-Phase {
    param([int]$PhaseNum, [string]$ProjectDir, [string]$StateContent)

    $pass = 0
    $fail = 0
    $total = 0

    switch ($PhaseNum) {
        0 {
            Write-Host "`n  Phase 0: Project Setup" -ForegroundColor White
            Write-Host "  ─────────────────────"

            $total = 3
            # Check project-state.yaml exists
            if (Test-Path (Join-Path $ProjectDir "project-state.yaml")) {
                Write-Pass "project-state.yaml exists"; $pass++
            } else { Write-Fail "project-state.yaml missing"; $fail++ }

            # Check project.yaml exists
            if (Test-Path (Join-Path $ProjectDir "project.yaml")) {
                Write-Pass "project.yaml exists"; $pass++
            } else { Write-Fail "project.yaml missing"; $fail++ }

            # Check project name is set
            $name = Get-YamlValue $StateContent "name"
            if ($name -and $name -ne '""' -and $name -ne "''") {
                Write-Pass "project.name is set: $name"; $pass++
            } else { Write-Fail "project.name is not set"; $fail++ }
        }

        1 {
            Write-Host "`n  Phase 1: Discovery" -ForegroundColor White
            Write-Host "  ──────────────────"

            $total = 4
            # Check project.yaml has discovery fields
            $projYaml = ""
            $projYamlPath = Join-Path $ProjectDir "project.yaml"
            if (Test-Path $projYamlPath) { $projYaml = Get-Content $projYamlPath -Raw }

            if ($projYaml -match "agentGoal:") {
                Write-Pass "agentGoal defined"; $pass++
            } else { Write-Fail "agentGoal not found in project.yaml"; $fail++ }

            if ($projYaml -match "dataSources:") {
                Write-Pass "dataSources section exists"; $pass++
            } else { Write-Fail "dataSources section missing"; $fail++ }

            if ($projYaml -match "constraints:") {
                Write-Pass "constraints section exists"; $pass++
            } else { Write-Fail "constraints section missing"; $fail++ }

            if ($projYaml -match "discoveryConfirmedAt:.*\d") {
                Write-Pass "discovery confirmed"; $pass++
            } else { Write-Warn "discoveryConfirmedAt not timestamped"; $fail++ }
        }

        2 {
            Write-Host "`n  Phase 2: Ideation" -ForegroundColor White
            Write-Host "  ─────────────────"

            $total = 3
            $projYaml = ""
            $projYamlPath = Join-Path $ProjectDir "project.yaml"
            if (Test-Path $projYamlPath) { $projYaml = Get-Content $projYamlPath -Raw }

            if ($projYaml -match "agentType:.*\w") {
                Write-Pass "agentType selected"; $pass++
            } else { Write-Fail "agentType not set"; $fail++ }

            if ($projYaml -match "workflowPattern:.*\w") {
                Write-Pass "workflowPattern selected"; $pass++
            } else { Write-Fail "workflowPattern not set"; $fail++ }

            if ($projYaml -match "ideationConfirmedAt:.*\d") {
                Write-Pass "ideation confirmed"; $pass++
            } else { Write-Warn "ideationConfirmedAt not timestamped"; $fail++ }
        }

        3 {
            Write-Host "`n  Phase 3: Architecture" -ForegroundColor White
            Write-Host "  ────────────────────"

            $total = 5
            $projYaml = ""
            $projYamlPath = Join-Path $ProjectDir "project.yaml"
            if (Test-Path $projYamlPath) { $projYaml = Get-Content $projYamlPath -Raw }

            if ($projYaml -match "llmBackend:.*\w") {
                Write-Pass "LLM backend selected"; $pass++
            } else { Write-Fail "llmBackend not set"; $fail++ }

            if ($projYaml -match "frameworkChoice:.*\w") {
                Write-Pass "framework selected"; $pass++
            } else { Write-Fail "frameworkChoice not set"; $fail++ }

            if ($projYaml -match "tools:") {
                Write-Pass "tools section exists"; $pass++
            } else { Write-Fail "tools section missing"; $fail++ }

            if ($projYaml -match "features:") {
                Write-Pass "enterprise features configured"; $pass++
            } else { Write-Fail "features section missing"; $fail++ }

            if ($projYaml -match "architectureConfirmedAt:.*\d") {
                Write-Pass "architecture confirmed"; $pass++
            } else { Write-Warn "architectureConfirmedAt not timestamped"; $fail++ }
        }

        4 {
            Write-Host "`n  Phase 4: Design" -ForegroundColor White
            Write-Host "  ───────────────"

            $total = 3
            $projYaml = ""
            $projYamlPath = Join-Path $ProjectDir "project.yaml"
            if (Test-Path $projYamlPath) { $projYaml = Get-Content $projYamlPath -Raw }

            if ($projYaml -match "systemPrompt:.*\S") {
                Write-Pass "system prompt defined"; $pass++
            } else { Write-Fail "systemPrompt not set"; $fail++ }

            if ($projYaml -match "designConfirmedAt:.*\d|teamDesignConfirmedAt:.*\d") {
                Write-Pass "design confirmed"; $pass++
            } else { Write-Warn "design not confirmed"; $fail++ }

            # Check prompt quality score (may be in project.yaml or state file)
            if ($projYaml -match "promptQualityScore:\s*([\d.]+)") {
                $score = [float]$Matches[1]
                if ($score -ge 7.0) {
                    Write-Pass "prompt quality score: $score (>= 7.0)"; $pass++
                } else {
                    Write-Fail "prompt quality score: $score (below 7.0 threshold)"; $fail++
                }
            } else {
                Write-Warn "promptQualityScore not found — may be tracked in conversation"; $fail++
            }
        }

        5 {
            Write-Host "`n  Phase 5: Generation" -ForegroundColor White
            Write-Host "  ──────────────────"

            $total = 3
            # Check for generated code files
            $agentFiles = Get-ChildItem -Path $ProjectDir -Recurse -Include "*.py" -ErrorAction SilentlyContinue
            if ($agentFiles.Count -gt 0) {
                Write-Pass "$($agentFiles.Count) Python files generated"; $pass++
            } else { Write-Fail "no .py files found in project directory"; $fail++ }

            # Check for __init__.py
            $initFile = Get-ChildItem -Path $ProjectDir -Recurse -Filter "__init__.py" -ErrorAction SilentlyContinue
            if ($initFile) {
                Write-Pass "__init__.py found (proper package structure)"; $pass++
            } else { Write-Warn "__init__.py missing — may not be a package"; $fail++ }

            # Check for requirements.txt
            $reqFile = Get-ChildItem -Path $ProjectDir -Recurse -Filter "requirements.txt" -ErrorAction SilentlyContinue
            if ($reqFile) {
                Write-Pass "requirements.txt exists"; $pass++
            } else { Write-Warn "requirements.txt missing"; $fail++ }
        }

        6 {
            Write-Host "`n  Phase 6: Review" -ForegroundColor White
            Write-Host "  ───────────────"

            $total = 2
            $reviewDir = Join-Path $ProjectDir "review"
            if (Test-Path $reviewDir) {
                $reviewFiles = Get-ChildItem -Path $reviewDir -Filter "*.md" -ErrorAction SilentlyContinue
                if ($reviewFiles.Count -gt 0) {
                    Write-Pass "$($reviewFiles.Count) review files found"; $pass++
                } else { Write-Fail "review/ directory exists but no .md files"; $fail++ }
            } else {
                # Check state file for review notes
                if ($StateContent -match "review findings") {
                    Write-Pass "review documented in state breadcrumbs"; $pass++
                } else { Write-Fail "no review artifacts found"; $fail++ }
            }

            $projYaml = ""
            $projYamlPath = Join-Path $ProjectDir "project.yaml"
            if (Test-Path $projYamlPath) { $projYaml = Get-Content $projYamlPath -Raw }

            if ($projYaml -match "reviewCompletedAt:.*\d") {
                Write-Pass "review completed"; $pass++
            } else { Write-Warn "reviewCompletedAt not timestamped"; $fail++ }
        }

        7 {
            Write-Host "`n  Phase 7: Documentation" -ForegroundColor White
            Write-Host "  ─────────────────────"

            $total = 3
            # Check for README.md in project
            $readme = Get-ChildItem -Path $ProjectDir -Filter "README.md" -ErrorAction SilentlyContinue
            if ($readme) {
                Write-Pass "README.md exists"; $pass++
            } else { Write-Fail "README.md missing"; $fail++ }

            # Check for doc files
            $docsDir = Join-Path $ProjectDir "docs"
            if (Test-Path $docsDir) {
                $docFiles = Get-ChildItem -Path $docsDir -Filter "*.md" -ErrorAction SilentlyContinue
                if ($docFiles.Count -ge 2) {
                    Write-Pass "$($docFiles.Count) doc files in docs/"; $pass++
                } else { Write-Warn "only $($docFiles.Count) doc files — expected at least 2"; $fail++ }
            } else {
                # Docs might be at top level
                $topDocs = Get-ChildItem -Path $ProjectDir -Filter "*.md" -ErrorAction SilentlyContinue |
                    Where-Object { $_.Name -ne "README.md" }
                if ($topDocs.Count -ge 2) {
                    Write-Pass "$($topDocs.Count) doc files at project root"; $pass++
                } else { Write-Fail "insufficient documentation files"; $fail++ }
            }

            $projYaml = ""
            $projYamlPath = Join-Path $ProjectDir "project.yaml"
            if (Test-Path $projYamlPath) { $projYaml = Get-Content $projYamlPath -Raw }

            if ($projYaml -match "documentationCompletedAt:.*\d") {
                Write-Pass "documentation completed"; $pass++
            } else { Write-Warn "documentationCompletedAt not timestamped"; $fail++ }
        }

        8 {
            Write-Host "`n  Phase 8: Testing" -ForegroundColor White
            Write-Host "  ────────────────"

            $total = 3
            # Check for test files
            $testFiles = Get-ChildItem -Path $ProjectDir -Recurse -Filter "test_*.py" -ErrorAction SilentlyContinue
            if ($testFiles.Count -gt 0) {
                Write-Pass "$($testFiles.Count) test files found"; $pass++
            } else { Write-Fail "no test_*.py files found"; $fail++ }

            # Check for CSV test harness
            $csvFile = Get-ChildItem -Path $ProjectDir -Recurse -Filter "test_cases.csv" -ErrorAction SilentlyContinue
            if ($csvFile) {
                Write-Pass "test_cases.csv harness exists"; $pass++
            } else { Write-Warn "test_cases.csv missing"; $fail++ }

            # Check for security tests
            $secTests = Get-ChildItem -Path $ProjectDir -Recurse -Filter "*security*" -ErrorAction SilentlyContinue
            if ($secTests) {
                Write-Pass "security test file found"; $pass++
            } else { Write-Warn "no security test file found"; $fail++ }
        }

        9 {
            Write-Host "`n  Phase 9: Deployment" -ForegroundColor White
            Write-Host "  ──────────────────"

            $total = 3
            # Check for deployment files
            $deployFiles = @("Dockerfile", "docker-compose.yaml", "docker-compose.yml",
                            "deploy.yaml", "k8s-manifest.yaml", ".github/workflows/*.yml",
                            "cloudbuild.yaml", "cloud-run.yaml")
            $foundDeploy = $false
            foreach ($pattern in $deployFiles) {
                if (Get-ChildItem -Path $ProjectDir -Recurse -Filter $pattern -ErrorAction SilentlyContinue) {
                    $foundDeploy = $true
                    break
                }
            }
            if ($foundDeploy) {
                Write-Pass "deployment config found"; $pass++
            } else { Write-Fail "no deployment config found"; $fail++ }

            # Check for HANDOFF.md
            $handoff = Get-ChildItem -Path $ProjectDir -Recurse -Filter "HANDOFF.md" -ErrorAction SilentlyContinue
            if ($handoff) {
                Write-Pass "HANDOFF.md exists"; $pass++
            } else { Write-Warn "HANDOFF.md missing"; $fail++ }

            $projYaml = ""
            $projYamlPath = Join-Path $ProjectDir "project.yaml"
            if (Test-Path $projYamlPath) { $projYaml = Get-Content $projYamlPath -Raw }

            if ($projYaml -match "deploymentCompletedAt:.*\d") {
                Write-Pass "deployment completed"; $pass++
            } else { Write-Warn "deploymentCompletedAt not timestamped"; $fail++ }
        }

        default {
            Write-Host "`n  Unknown phase: $PhaseNum" -ForegroundColor Red
            return
        }
    }

    # Summary
    $color = if ($pass -eq $total) { "Green" } elseif ($fail -eq 0) { "Yellow" } else { "Red" }
    $result = if ($pass -eq $total) { "PASS" } else { "FAIL" }
    Write-Host "`n  ► Phase ${PhaseNum}: $result ($pass/$total checks passed)" -ForegroundColor $color
    Write-Host ""

    return @{ Pass = $pass; Fail = $fail; Total = $total }
}

# ── Main ────────────────────────────────────────────────────

Write-Host ""
Write-Host "  ╔══════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "  ║   AOB Wizard — Phase Validator                  ║" -ForegroundColor Cyan
Write-Host "  ╚══════════════════════════════════════════════════╝" -ForegroundColor Cyan

# Find project
$statePath = Find-ProjectState
if (-not $statePath) {
    Write-Host ""
    Write-Warn "No project-state.yaml found in aob-projects/"
    Write-Info "Start the wizard first: the AI will create this file during Phase 0"
    Write-Host ""
    exit 0
}

$projectDir = Split-Path $statePath -Parent
$projectName = Split-Path $projectDir -Leaf
$stateContent = Get-Content $statePath -Raw

Write-Info "Project: $projectName"
Write-Info "Path: $projectDir"

# Get current phase from state file
$currentPhase = 0
if ($stateContent -match "(?m)^\s*phase:\s*(\d+)") {
    $currentPhase = [int]$Matches[1]
}

$currentStatus = Get-YamlValue $stateContent "status"
Write-Info "Current position: Phase $currentPhase ($currentStatus)"

if ($Status) {
    # Status mode — just show summary
    Write-Host ""
    Write-Host "  Breadcrumbs:" -ForegroundColor White
    $breadcrumbMatches = [regex]::Matches($stateContent, "(?m)- phase: (\d+)\s*\n\s*phase_name: (.+)")
    if ($breadcrumbMatches.Count -eq 0) {
        Write-Info "No completed phases yet"
    } else {
        foreach ($m in $breadcrumbMatches) {
            Write-Host "    ✅ Phase $($m.Groups[1].Value): $($m.Groups[2].Value.Trim())" -ForegroundColor Green
        }
    }
    Write-Host ""
    exit 0
}

if ($All) {
    # Validate all phases from 0 to current
    Write-Host ""
    Write-Host "  Validating phases 0 through $currentPhase..." -ForegroundColor White
    $totalPass = 0; $totalFail = 0; $totalChecks = 0
    for ($i = 0; $i -le $currentPhase; $i++) {
        $result = Test-Phase -PhaseNum $i -ProjectDir $projectDir -StateContent $stateContent
        if ($result) {
            $totalPass += $result.Pass
            $totalFail += $result.Fail
            $totalChecks += $result.Total
        }
    }
    Write-Host "  ═══════════════════════════════════════════" -ForegroundColor Cyan
    $overallColor = if ($totalFail -eq 0) { "Green" } else { "Red" }
    Write-Host "  OVERALL: $totalPass/$totalChecks checks passed" -ForegroundColor $overallColor
    Write-Host ""
} elseif ($Phase -ge 0) {
    # Validate specific phase
    Test-Phase -PhaseNum $Phase -ProjectDir $projectDir -StateContent $stateContent
} else {
    # Validate current phase
    Test-Phase -PhaseNum $currentPhase -ProjectDir $projectDir -StateContent $stateContent
}
