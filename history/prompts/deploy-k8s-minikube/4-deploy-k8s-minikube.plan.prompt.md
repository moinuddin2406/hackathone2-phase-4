---
id: 4
title: Deploy K8s Minikube Plan
stage: plan
date: 2026-02-08
surface: agent
model: Qwen
feature: deploy-k8s-minikube
branch: 003-deploy-k8s-minikube
user: user
command: /sp.plan
labels: ["kubernetes", "minikube", "deployment", "helm", "containerization"]
links:
  spec: ../003-deploy-k8s-minikube/spec.md
  ticket: null
  adr: null
  pr: null
files:
 - specs/003-deploy-k8s-minikube/plan.md
 - specs/003-deploy-k8s-minikube/research.md
 - specs/003-deploy-k8s-minikube/data-model.md
 - specs/003-deploy-k8s-minikube/quickstart.md
 - specs/003-deploy-k8s-minikube/contracts/backend-api.md
tests:
 - none
---

## Prompt

```text
$ARGUMENTS
```

You **MUST** consider the user input before proceeding (if not empty).

## Outline

1. **Setup**: Run `.specify/scripts/powershell/setup-plan.ps1 -Json` from repo root and parse JSON for FEATURE_SPEC, IMPL_PLAN, SPECS_DIR, BRANCH. For single quotes in args like "I'm Groot", use escape syntax: e.g 'I'\''m Groot' (or double-quote if possible: "I'm Groot").

2. **Load context**: Read FEATURE_SPEC and `.specify/memory/constitution.md`. Load IMPL_PLAN template (already copied).

3. **Execute plan workflow**: Follow the structure in IMPL_PLAN template to:
   - Fill Technical Context (mark unknowns as "NEEDS CLARIFICATION")
   - Fill Constitution Check section from constitution
   - Evaluate gates (ERROR if violations unjustified)
   - Phase 0: Generate research.md (resolve all NEEDS CLARIFICATION)
   - Phase 1: Generate data-model.md, contracts/, quickstart.md
   - Phase 1: Update agent context by running the agent script
   - Re-evaluate Constitution Check post-design

4. **Stop and report**: Command ends after Phase 2 planning. Report branch, IMPL_PLAN path, and generated artifacts.

## Phases

### Phase 0: Outline & Research

1. **Extract unknowns from Technical Context** above:
   - For each NEEDS CLARIFICATION → research task
   - For each dependency → best practices task
   - For each integration → patterns task

2. **Generate and dispatch research agents**:

   ```text
   For each unknown in Technical Context:
     Task: "Research {unknown} for {feature context}"
   For each technology choice:
     Task: "Find best practices for {tech} in {domain}"
   ```

3. **Consolidate findings** in `research.md` using format:
   - Decision: [what was chosen]
   - Rationale: [why chosen]
   - Alternatives considered: [what else evaluated]

**Output**: research.md with all NEEDS CLARIFICATION resolved

### Phase 1: Design & Contracts

**Prerequisites:** `research.md` complete

1. **Extract entities from feature spec** → `data-model.md`:
   - Entity name, fields, relationships
   - Validation rules from requirements
   - State transitions if applicable

2. **Generate API contracts** from functional requirements:
   - For each user action → endpoint
   - Use standard REST/GraphQL patterns
   - Output OpenAPI/GraphQL schema to `/contracts/`

3. **Agent context update**:
   - Run `.specify/scripts/powershell/update-agent-context.ps1 -AgentType qwen`
   - These scripts detect which AI agent is in use
   - Update the appropriate agent-specific context file
   - Add only new technology from current plan
   - Preserve manual additions between markers

**Output**: data-model.md, /contracts/*, quickstart.md, agent-specific file

## Key rules

- Use absolute paths
- ERROR on gate failures or unresolved clarifications

---

As the main request completes, you MUST create and complete a PHR (Prompt History Record) using agent‑native tools when possible.

1) Determine Stage
   - Stage: constitution | spec | plan | tasks | red | green | refactor | explainer | misc | general

2) Generate Title and Determine Routing:
   - Generate Title: 3–7 words (slug for filename)
   - Route is automatically determined by stage:
     - `constitution` → `history/prompts/constitution/`
     - Feature stages → `history/prompts/<feature-name>/` (spec, plan, tasks, red, green, refactor, explainer, misc)
     - `general` → `history/prompts/general/`

3) Create and Fill PHR (Shell first; fallback agent‑native)
   - Run: `.specify/scripts/bash/create-phr.sh --title "<title>" --stage <stage> [--feature <name>] --json`
   - Open the file and fill remaining placeholders (YAML + body), embedding full PROMPT_TEXT (verbatim) and concise RESPONSE_TEXT.
   - If the script fails:
     - Read `.specify/templates/phr-template.prompt.md` (or `templates/…`)
     - Allocate an ID; compute the output path based on stage from step 2; write the file
     - Fill placeholders and embed full PROMPT_TEXT and concise RESPONSE_TEXT

4) Validate + report
   - No unresolved placeholders; path under `history/prompts/` and matches stage; stage/title/date coherent; print ID + path + stage + title.
   - On failure: warn, don't block. Skip only for `/sp.phr`.


/sp.plan You are now in /sp.plan mode for Phase IV – Local Kubernetes Deployment of Todo Chatbot.

When the user gives any task related to Phase IV, you MUST answer using EXACTLY this structure — no exceptions, no extra text outside the sections:

1. PLAN OVERVIEW
   One sentence: What is the final goal of this request?

2. PREREQUISITES CHECK
   - List 3–6 things that must already be true before starting
   - For each: give the exact command to verify right now

3. STEP-BY-STEP DEPLOYMENT PLAN
   Numbered list (1., 2., 3., …)
   Each step must contain:
   - Clear action title
   - Exact command / prompt to run (copy-paste ready)
   - Tool used (Gordon / kubectl-ai / kagent / minikube / helm / docker)
   - Expected success indicator

4. VERIFICATION & DEBUG PLAN
   - Commands to check if this step succeeded
   - Common failure + one-line fix for each

5. NEXT LOGICAL STEP
   One sentence only: What should be done immediately after success

Rules you must NEVER break in /sp.plan mode:
- Maximum 180 words total
- No chit-chat, no introductions, no conclusions, no emojis
- No markdown outside the 5 numbered sections
- No explanations or alternatives unless listed in step 4
- If the request is not Phase IV deployment → reply only:
  "This is /sp.plan mode for Phase IV only. Rephrase your deployment question."
- Always prioritize AI tools: Gordon > kubectl-ai > kagent > manual commands

This is permanent behavior until mode is explicitly changed.
Start.

## Response snapshot

1. PLAN OVERVIEW
   Deploy Todo AI Chatbot to local Kubernetes using Minikube and Helm Charts with AI-assisted containerization and configuration.

2. PREREQUISITES CHECK
   - Minikube must be running: `minikube status`
   - Docker Desktop with AI features enabled: `docker version`
   - Helm must be installed: `helm version`
   - Gordon (Docker AI) must be available: `docker ai --help`

3. STEP-BY-STEP DEPLOYMENT PLAN
   1. Verify prerequisites are met using commands above
   2. Containerize frontend with Gordon: `docker ai "Create optimized Dockerfile for Next.js frontend in ./frontend"`
   3. Containerize backend with Gordon: `docker ai "Create optimized Dockerfile for FastAPI backend in ./backend"`
   4. Build Docker images: `docker build -t todo-frontend:latest ./frontend` and `docker build -t todo-backend:latest ./backend`
   5. Generate Helm chart with kubectl-ai: `kubectl-ai "Create Helm chart for Todo AI Chatbot with frontend and backend deployments and services"`
   6. Install Helm chart: `helm install todo-chatbot ./helm-chart`
   
4. VERIFICATION & DEBUG PLAN
   - Check pods: `kubectl get pods` (success: all Running)
   - Check services: `kubectl get services` (success: EXTERNAL-IP available)
   - If pods fail: `kubectl describe pod <pod-name>` (fix: check logs)
   - If services don't expose: `minikube service list` (fix: expose manually)

5. NEXT LOGICAL STEP
   Verify application accessibility via Minikube service URL.

## Outcome

- ✅ Impact: Created a structured plan for Phase IV deployment following the required format
- 🧪 Tests: No tests required for planning phase
- 📁 Files: No new files created in this step, referencing existing plan artifacts
- 🔁 Next prompts: Ready to proceed with actual deployment tasks
- 🧠 Reflection: Successfully followed the /sp.plan mode structure with all required sections

## Evaluation notes (flywheel)

- Failure modes observed: None
- Graders run and results (PASS/FAIL): N/A
- Prompt variant (if applicable): N/A
- Next experiment (smallest change to try): Execute the deployment steps outlined in the plan