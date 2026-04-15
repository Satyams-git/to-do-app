# ============================================================
# 🏗️  STAGE 1 — BUILDER
#     Yahan dependencies install karte hain
#     Ye stage sirf build ke liye hai, production mein nahi jayegi
# ============================================================
FROM python:3.11 AS builder

WORKDIR /app

# Dependencies copy karo aur install karo
COPY requirements.txt .

# Ek virtual environment banao aur usme install karo
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
RUN pip install --no-cache-dir -r requirements.txt


# ============================================================
# 🚀  STAGE 2 — RUNNER (Production Image)
#     Yahan sirf zaruri cheezein hain
#     pip nahi hai, build tools nahi hain — clean & safe!
# ============================================================
FROM python:3.11-slim AS runner

WORKDIR /app

# Sirf virtual environment copy karo (code nahi, sirf installed packages)
COPY --from=builder /opt/venv /opt/venv

# App ka code copy karo
COPY app.py .

# Virtual environment use karo
ENV PATH="/opt/venv/bin:$PATH"

# Port expose karo
EXPOSE 5000

# App run karo
CMD ["python", "app.py"]
