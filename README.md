# AI Experts Assignment (Python)

This assignment evaluates your ability to:

- set up a small Python project to run reliably (locally + in Docker),
- pin dependencies for reproducible installs,
- write focused tests to reproduce a bug,
- implement a minimal, reviewable fix.

## What you will do

### 1) Dockerfile (required)

Create a `Dockerfile` so the project can run the test suite in a non-interactive, CI-style environment.

Requirements:

- requirements.txt exists and is used during build (pip install -r requirements.txt)
- pytest must be included/pinned in requirements.txt
- The image must run tests by default (use: `CMD ["python", "-m", "pytest", "-v"]`).
- The build must install dependencies from `requirements.txt`.

### 2) requirements.txt (required)

Create a `requirements.txt` with pinned versions, using this format:

- `package==x.y.z`

### 3) README updates (required)

Update this README to include:

- how to run the tests locally,
- how to build and run tests with Docker.

### 4) Find + fix a bug (required)

There is a bug somewhere in this repository.

Your tasks:

- Identify the bug.
- Apply the smallest possible fix to make the tests pass.
- Keep the change minimal and reviewable (no refactors).

## Constraints

- Keep changes minimal and reviewable.
- Do not refactor unrelated code.
- Do not introduce extra tooling unless required.
- You may add tests and the smallest code change needed to fix the bug.

### 5) EXPLANATION.md (required)

Create `EXPLANATION.md` (max 250 words) containing:

# AI Experts Assignment (Python)

This repository contains a small Python project with tests. The exercises cover:

- setting up a reproducible environment (local + Docker)
- pinning dependencies
- writing focused tests to reproduce a bug and applying a minimal fix

## Running tests

How to run tests locally:

1. Create and activate a virtual environment (optional but recommended):

```bash
python -m venv .venv
source .venv/bin/activate
```

2. Install dependencies:

```bash
pip install -r requirements.txt
```

3. Run the test suite:

```bash
pytest -v
```

How to build and run tests with Docker:

1. Build the image:

```bash
docker build -t ai-experts-assignment-3 .
```

2. Run the tests (container will execute `pytest -v` by default):

```bash
docker run --rm ai-experts-assignment-3
```

## Notes for reviewers

- The Dockerfile installs dependencies from `requirements.txt` and runs `pytest -v` by default.
- See `Explanation.md` for details about the bug, why it happened, and why the minimal fix solves it.
