# 🐍 Todo REST API — Multi-Stage Docker Demo

## Ye Project Kya Sikhata Hai?

Multi-Stage Docker build ka use karke **production-ready** image banana —
jisme sirf wahi hoga jo **zaruri** hai.

---

## 📁 Files

| File | Kaam |
|------|------|
| `app.py` | Flask Todo API — CRUD operations |
| `requirements.txt` | Python dependencies |
| `Dockerfile` | ⭐ Multi-stage magic |

---

## 🐳 Docker Commands

### Step 1 — Image Build karo
```bash
docker build -t todo-api .
```

### Step 2 — Container Run karo
```bash
docker run -p 5000:5000 todo-api
```

### Step 3 — Image size dekho (WOW moment! 😮)
```bash
docker images
```

---

## 🧪 API Test karo (curl se)

```bash
# Sabhi todos dekho
curl http://localhost:5000/todos

# Naya todo banao
curl -X POST http://localhost:5000/todos \
  -H "Content-Type: application/json" \
  -d '{"title": "Docker seekhna hai"}'

# Todo complete karo (id=1)
curl -X PUT http://localhost:5000/todos/1

# Todo delete karo (id=1)
curl -X DELETE http://localhost:5000/todos/1
```

---

## 🏗️ Multi-Stage Build — Kyun?

```
Stage 1 (Builder)          Stage 2 (Runner)
─────────────────          ────────────────
python:3.11                python:3.11-slim
~1 GB                      ~60 MB
pip install karo           Sirf venv copy karo
                           pip nahi hai!
                           Build tools nahi hain!
```

### 3 Fayde:
1. **Chhoti image** — deploy fast hoti hai
2. **Secure** — unnecessary tools production mein nahi
3. **Clean** — sirf app ka code aur dependencies

---

## 🎓 Classroom Discussion Points

1. `AS builder` aur `AS runner` kyun likhte hain?
2. `COPY --from=builder` kya karta hai?
3. `python:3.11` vs `python:3.11-slim` mein kya farak hai?
4. Agar single stage use karte toh kya hota?
