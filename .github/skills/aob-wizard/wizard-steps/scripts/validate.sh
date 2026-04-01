#!/usr/bin/env bash
# AOB Wizard Phase Validator — Mac/Linux Bash
#
# Usage:
#   ./validate.sh                   Validate current phase
#   ./validate.sh 3                 Validate a specific phase
#   ./validate.sh --all             Validate all completed phases
#   ./validate.sh --status          Show project status summary
#
# Requires: bash 3.2+ (ships with macOS and all Linux distros)
# No external dependencies.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AOB_PROJECTS="$SCRIPT_DIR/../../aob-projects"

# ── Colors ──────────────────────────────────────────────────
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m'

pass_msg()  { echo -e "  ${GREEN}[PASS]${NC} $1"; }
fail_msg()  { echo -e "  ${RED}[FAIL]${NC} $1"; }
warn_msg()  { echo -e "  ${YELLOW}[WARN]${NC} $1"; }
info_msg()  { echo -e "  ${CYAN}[INFO]${NC} $1"; }

# ── Find project ────────────────────────────────────────────
find_project_state() {
    if [ ! -d "$AOB_PROJECTS" ]; then
        echo ""
        return
    fi
    # Find most recently modified project-state.yaml
    local state_file
    state_file=$(find "$AOB_PROJECTS" -name "project-state.yaml" -type f 2>/dev/null | head -1)
    echo "$state_file"
}

# ── Simple YAML value getter ───────────────────────────────
get_yaml_value() {
    local content="$1"
    local key="$2"
    echo "$content" | grep -m1 "^\s*${key}:" | sed "s/.*${key}:\s*//" | tr -d '"' | tr -d "'" | xargs
}

# ── Phase validators ───────────────────────────────────────
PASS_COUNT=0
FAIL_COUNT=0
TOTAL_COUNT=0

reset_counts() { PASS_COUNT=0; FAIL_COUNT=0; TOTAL_COUNT=0; }

check_pass() { ((PASS_COUNT++)); ((TOTAL_COUNT++)); pass_msg "$1"; }
check_fail() { ((FAIL_COUNT++)); ((TOTAL_COUNT++)); fail_msg "$1"; }
check_warn() { ((FAIL_COUNT++)); ((TOTAL_COUNT++)); warn_msg "$1"; }

validate_phase() {
    local phase_num="$1"
    local project_dir="$2"
    local state_content="$3"

    reset_counts
    local proj_yaml=""
    if [ -f "$project_dir/project.yaml" ]; then
        proj_yaml=$(cat "$project_dir/project.yaml")
    fi

    case $phase_num in
        0)
            echo -e "\n  ${WHITE}Phase 0: Project Setup${NC}"
            echo "  ─────────────────────"

            if [ -f "$project_dir/project-state.yaml" ]; then
                check_pass "project-state.yaml exists"
            else check_fail "project-state.yaml missing"; fi

            if [ -f "$project_dir/project.yaml" ]; then
                check_pass "project.yaml exists"
            else check_fail "project.yaml missing"; fi

            local name
            name=$(get_yaml_value "$state_content" "name")
            if [ -n "$name" ]; then
                check_pass "project.name is set: $name"
            else check_fail "project.name is not set"; fi
            ;;

        1)
            echo -e "\n  ${WHITE}Phase 1: Discovery${NC}"
            echo "  ──────────────────"

            if echo "$proj_yaml" | grep -q "agentGoal:"; then
                check_pass "agentGoal defined"
            else check_fail "agentGoal not found in project.yaml"; fi

            if echo "$proj_yaml" | grep -q "dataSources:"; then
                check_pass "dataSources section exists"
            else check_fail "dataSources section missing"; fi

            if echo "$proj_yaml" | grep -q "constraints:"; then
                check_pass "constraints section exists"
            else check_fail "constraints section missing"; fi

            if echo "$proj_yaml" | grep -qE "discoveryConfirmedAt:.*[0-9]"; then
                check_pass "discovery confirmed"
            else check_warn "discoveryConfirmedAt not timestamped"; fi
            ;;

        2)
            echo -e "\n  ${WHITE}Phase 2: Ideation${NC}"
            echo "  ─────────────────"

            if echo "$proj_yaml" | grep -qE "agentType:.*[a-z]"; then
                check_pass "agentType selected"
            else check_fail "agentType not set"; fi

            if echo "$proj_yaml" | grep -qE "workflowPattern:.*[a-z]"; then
                check_pass "workflowPattern selected"
            else check_fail "workflowPattern not set"; fi

            if echo "$proj_yaml" | grep -qE "ideationConfirmedAt:.*[0-9]"; then
                check_pass "ideation confirmed"
            else check_warn "ideationConfirmedAt not timestamped"; fi
            ;;

        3)
            echo -e "\n  ${WHITE}Phase 3: Architecture${NC}"
            echo "  ────────────────────"

            if echo "$proj_yaml" | grep -qE "llmBackend:.*[a-z]"; then
                check_pass "LLM backend selected"
            else check_fail "llmBackend not set"; fi

            if echo "$proj_yaml" | grep -qE "frameworkChoice:.*[a-z]"; then
                check_pass "framework selected"
            else check_fail "frameworkChoice not set"; fi

            if echo "$proj_yaml" | grep -q "tools:"; then
                check_pass "tools section exists"
            else check_fail "tools section missing"; fi

            if echo "$proj_yaml" | grep -q "features:"; then
                check_pass "enterprise features configured"
            else check_fail "features section missing"; fi

            if echo "$proj_yaml" | grep -qE "architectureConfirmedAt:.*[0-9]"; then
                check_pass "architecture confirmed"
            else check_warn "architectureConfirmedAt not timestamped"; fi
            ;;

        4)
            echo -e "\n  ${WHITE}Phase 4: Design${NC}"
            echo "  ───────────────"

            if echo "$proj_yaml" | grep -qE "systemPrompt:.*\S"; then
                check_pass "system prompt defined"
            else check_fail "systemPrompt not set"; fi

            if echo "$proj_yaml" | grep -qE "(designConfirmedAt|teamDesignConfirmedAt):.*[0-9]"; then
                check_pass "design confirmed"
            else check_warn "design not confirmed"; fi

            if echo "$proj_yaml" | grep -qE "promptQualityScore:"; then
                check_pass "prompt quality score recorded"
            else check_warn "promptQualityScore not found"; fi
            ;;

        5)
            echo -e "\n  ${WHITE}Phase 5: Generation${NC}"
            echo "  ──────────────────"

            local py_count
            py_count=$(find "$project_dir" -name "*.py" 2>/dev/null | wc -l | xargs)
            if [ "$py_count" -gt 0 ]; then
                check_pass "$py_count Python files generated"
            else check_fail "no .py files found in project directory"; fi

            if find "$project_dir" -name "__init__.py" 2>/dev/null | grep -q .; then
                check_pass "__init__.py found (proper package structure)"
            else check_warn "__init__.py missing — may not be a package"; fi

            if find "$project_dir" -name "requirements.txt" 2>/dev/null | grep -q .; then
                check_pass "requirements.txt exists"
            else check_warn "requirements.txt missing"; fi
            ;;

        6)
            echo -e "\n  ${WHITE}Phase 6: Review${NC}"
            echo "  ───────────────"

            if [ -d "$project_dir/review" ]; then
                local review_count
                review_count=$(find "$project_dir/review" -name "*.md" 2>/dev/null | wc -l | xargs)
                if [ "$review_count" -gt 0 ]; then
                    check_pass "$review_count review files found"
                else check_fail "review/ directory exists but no .md files"; fi
            else
                if echo "$state_content" | grep -q "review findings"; then
                    check_pass "review documented in state breadcrumbs"
                else check_fail "no review artifacts found"; fi
            fi

            if echo "$proj_yaml" | grep -qE "reviewCompletedAt:.*[0-9]"; then
                check_pass "review completed"
            else check_warn "reviewCompletedAt not timestamped"; fi
            ;;

        7)
            echo -e "\n  ${WHITE}Phase 7: Documentation${NC}"
            echo "  ─────────────────────"

            if [ -f "$project_dir/README.md" ]; then
                check_pass "README.md exists"
            else check_fail "README.md missing"; fi

            if [ -d "$project_dir/docs" ]; then
                local doc_count
                doc_count=$(find "$project_dir/docs" -name "*.md" 2>/dev/null | wc -l | xargs)
                if [ "$doc_count" -ge 2 ]; then
                    check_pass "$doc_count doc files in docs/"
                else check_warn "only $doc_count doc files — expected at least 2"; fi
            else check_fail "docs/ directory missing"; fi

            if echo "$proj_yaml" | grep -qE "documentationCompletedAt:.*[0-9]"; then
                check_pass "documentation completed"
            else check_warn "documentationCompletedAt not timestamped"; fi
            ;;

        8)
            echo -e "\n  ${WHITE}Phase 8: Testing${NC}"
            echo "  ────────────────"

            local test_count
            test_count=$(find "$project_dir" -name "test_*.py" 2>/dev/null | wc -l | xargs)
            if [ "$test_count" -gt 0 ]; then
                check_pass "$test_count test files found"
            else check_fail "no test_*.py files found"; fi

            if find "$project_dir" -name "test_cases.csv" 2>/dev/null | grep -q .; then
                check_pass "test_cases.csv harness exists"
            else check_warn "test_cases.csv missing"; fi

            if find "$project_dir" -name "*security*" 2>/dev/null | grep -q .; then
                check_pass "security test file found"
            else check_warn "no security test file found"; fi
            ;;

        9)
            echo -e "\n  ${WHITE}Phase 9: Deployment${NC}"
            echo "  ──────────────────"

            local found_deploy=false
            for pattern in Dockerfile docker-compose.yaml docker-compose.yml deploy.yaml k8s-manifest.yaml cloudbuild.yaml cloud-run.yaml; do
                if find "$project_dir" -name "$pattern" 2>/dev/null | grep -q .; then
                    found_deploy=true
                    break
                fi
            done
            if $found_deploy; then
                check_pass "deployment config found"
            else check_fail "no deployment config found"; fi

            if find "$project_dir" -name "HANDOFF.md" 2>/dev/null | grep -q .; then
                check_pass "HANDOFF.md exists"
            else check_warn "HANDOFF.md missing"; fi

            if echo "$proj_yaml" | grep -qE "deploymentCompletedAt:.*[0-9]"; then
                check_pass "deployment completed"
            else check_warn "deploymentCompletedAt not timestamped"; fi
            ;;

        *)
            echo -e "\n  ${RED}Unknown phase: $phase_num${NC}"
            return
            ;;
    esac

    # Summary
    local color="$GREEN"
    local result="PASS"
    if [ $FAIL_COUNT -gt 0 ]; then
        color="$RED"
        result="FAIL"
    fi
    echo -e "\n  ${color}► Phase ${phase_num}: ${result} (${PASS_COUNT}/${TOTAL_COUNT} checks passed)${NC}\n"
}

# ── Main ────────────────────────────────────────────────────

echo ""
echo -e "  ${CYAN}╔══════════════════════════════════════════════════╗${NC}"
echo -e "  ${CYAN}║   AOB Wizard — Phase Validator                  ║${NC}"
echo -e "  ${CYAN}╚══════════════════════════════════════════════════╝${NC}"

state_path=$(find_project_state)
if [ -z "$state_path" ]; then
    echo ""
    warn_msg "No project-state.yaml found in aob-projects/"
    info_msg "Start the wizard first: the AI will create this file during Phase 0"
    echo ""
    exit 0
fi

project_dir=$(dirname "$state_path")
project_name=$(basename "$project_dir")
state_content=$(cat "$state_path")

info_msg "Project: $project_name"
info_msg "Path: $project_dir"

# Get current phase
current_phase=$(echo "$state_content" | grep -m1 "^\s*phase:" | head -1 | sed 's/.*phase:\s*//' | xargs)
current_phase=${current_phase:-0}
current_status=$(get_yaml_value "$state_content" "status")
info_msg "Current position: Phase $current_phase ($current_status)"

case "${1:-}" in
    --status|-s)
        echo ""
        echo -e "  ${WHITE}Breadcrumbs:${NC}"
        if echo "$state_content" | grep -q "- phase:"; then
            echo "$state_content" | grep -A1 "- phase:" | grep "phase_name:" | while read -r line; do
                name=$(echo "$line" | sed 's/.*phase_name:\s*//' | tr -d '"')
                echo -e "    ${GREEN}✅ $name${NC}"
            done
        else
            info_msg "No completed phases yet"
        fi
        echo ""
        ;;

    --all|-a)
        echo ""
        echo -e "  ${WHITE}Validating phases 0 through $current_phase...${NC}"
        for i in $(seq 0 "$current_phase"); do
            validate_phase "$i" "$project_dir" "$state_content"
        done
        ;;

    [0-9])
        validate_phase "$1" "$project_dir" "$state_content"
        ;;

    *)
        validate_phase "$current_phase" "$project_dir" "$state_content"
        ;;
esac
