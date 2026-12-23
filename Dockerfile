# Official image ships the browsers + system deps pre-installed,
# which keeps versions (and so visual tests) consistent everywhere.
# Its tag must match playwright in requirements.txt (1.66.1). CI builds this image
# and launches Chromium in it on every push (.github/workflows/docker.yml).
FROM mcr.microsoft.com/playwright/python:v1.66.1-noble

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .
# Run as the image's unprivileged pwuser, not root.
RUN chown -R pwuser:pwuser /app
USER pwuser

# Run the suite headless by default.
CMD ["pytest"]
