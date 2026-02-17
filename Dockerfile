FROM python:3.12-alpine AS builder

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Build dependencies (only here)
RUN apk add --no-cache \
    build-base \
    libffi-dev

# Create virtual environment
RUN python -m venv /venv
ENV PATH="/venv/bin:$PATH"

# Install dependencies
COPY requirements.txt .
RUN pip install --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Copy source & tests
COPY app/ ./app/
COPY tests/ ./tests/

# Run tests
RUN pytest tests -v


# ---------- Runtime stage (minimal) ----------
FROM python:3.12-alpine

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Runtime-only libs (NO compiler)
RUN apk add --no-cache libffi

# Copy virtualenv only
COPY --from=builder /venv /venv
ENV PATH="/venv/bin:$PATH"

# Copy app code only (no tests)
COPY app/ ./app/

# Non-root user
RUN adduser -D appuser
USER appuser

CMD ["python", "-m", "app"]