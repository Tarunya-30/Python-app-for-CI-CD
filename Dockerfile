FROM python:3.12-slim

# Keep Python output unbuffered and skip .pyc files
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Copy repository files needed by the profile updater scripts
COPY scripts/ ./scripts/
COPY assets/ ./assets/
COPY README.md stats.json ./

# Optional: uncomment if your scripts use third-party packages (e.g., requests, Pillow)
# RUN pip install --no-cache-dir requests pillow

# Run as a non-root user
RUN useradd -m appuser && chown -R appuser:appuser /app
USER appuser

# Default command runs the README updater script
CMD ["python", "scripts/update_readme.py"]
