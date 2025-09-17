# 🚀 API Testing Quick Start

Hướng dẫn nhanh để test API backend PotholeEye.

## ⚡ Quick Start

### 1. Khởi động API Service
```bash
# Chạy script tự động
./start-api-for-testing.sh

# Hoặc chạy thủ công
docker-compose -f docker-compose.microservices.yml up -d postgres api-service
```

### 2. Import Postman Collection
1. Mở Postman
2. Import `PotholeEye_API_Collection.postman_collection.json`
3. Import `PotholeEye_Environment.postman_environment.json`
4. Chọn environment "PotholeEye Environment"

### 3. Test API
1. **Health Check** → `GET /health`
2. **Device Login** → `POST /api/v1/auth/login` (lấy token)
3. **Get User** → `GET /api/v1/users/me`
4. **Get Stats** → `GET /api/v1/stats`

## 🔗 API Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/health` | Health check | ❌ |
| POST | `/api/v1/auth/login` | Device login | ❌ |
| POST | `/api/v1/auth/refresh` | Refresh token | ✅ |
| GET | `/api/v1/users/me` | Get current user | ✅ |
| PATCH | `/api/v1/users/me` | Update user | ✅ |
| GET | `/api/v1/devices/me` | Get current device | ✅ |
| PATCH | `/api/v1/devices/me` | Update device | ✅ |
| GET | `/api/v1/stats` | System statistics | ✅ |
| GET | `/api/v1/road-issues` | Get road issues | ✅ |
| GET | `/api/v1/data-packages` | Get data packages | ✅ |

## 📊 Expected Results

### Health Check
```json
{
  "status": "healthy",
  "database": "connected",
  "service": "api-service"
}
```

### Login Response
```json
{
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...",
  "token_type": "bearer"
}
```

## 🐛 Troubleshooting

### API không chạy
```bash
# Check logs
docker-compose -f docker-compose.microservices.yml logs api-service

# Restart
docker-compose -f docker-compose.microservices.yml restart api-service
```

### Database lỗi
```bash
# Check database
docker-compose -f docker-compose.microservices.yml logs postgres

# Restart database
docker-compose -f docker-compose.microservices.yml restart postgres
```

### 401 Unauthorized
- Chạy **Device Login** request trước
- Kiểm tra token trong environment variables

## 📚 Documentation

- **Full Guide**: `API_TESTING_GUIDE.md`
- **API Docs**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

## 🛑 Stop Services

```bash
docker-compose -f docker-compose.microservices.yml down
```

---

**Ready to test! 🎉**
