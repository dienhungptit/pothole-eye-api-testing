# 🧪 PotholeEye API Testing Guide

Hướng dẫn test API backend của PotholeEye sử dụng Postman.

## 📋 Prerequisites

### 1. Cài đặt Postman
- Download và cài đặt [Postman](https://www.postman.com/downloads/)
- Hoặc sử dụng Postman web version

### 2. Khởi động API Service
```bash
# Chạy API service
cd api-service
python main.py

# Hoặc sử dụng Docker
docker-compose -f docker-compose.microservices.yml up -d api-service
```

### 3. Khởi động Database
```bash
# Chạy PostgreSQL
docker-compose -f docker-compose.microservices.yml up -d postgres
```

## 🚀 Import Collection

### 1. Import Collection
1. Mở Postman
2. Click **Import** button
3. Chọn file `PotholeEye_API_Collection.postman_collection.json`
4. Click **Import**

### 2. Import Environment
1. Click **Import** button
2. Chọn file `PotholeEye_Environment.postman_environment.json`
3. Click **Import**
4. Chọn environment **PotholeEye Environment** từ dropdown

## 🧪 Testing Workflow

### Step 1: Health Check
1. Chọn request **Health Check**
2. Click **Send**
3. Kiểm tra response:
   ```json
   {
     "status": "healthy",
     "timestamp": "2024-09-17T14:30:00Z",
     "database": "connected",
     "service": "api-service"
   }
   ```

### Step 2: Device Login
1. Chọn request **Device Login**
2. Click **Send**
3. Kiểm tra response có `access_token`
4. Token sẽ tự động được lưu vào environment

### Step 3: Test Authenticated Endpoints
Sau khi có token, test các endpoints cần authentication:

#### User Management
- **Get Current User**: Lấy thông tin user hiện tại
- **Update Current User**: Cập nhật thông tin user

#### Device Management
- **Get Current Device**: Lấy thông tin device hiện tại
- **Update Current Device**: Cập nhật thông tin device

#### Data Endpoints
- **Get Road Issues**: Lấy danh sách road issues
- **Get Data Packages**: Lấy danh sách data packages
- **System Statistics**: Lấy thống kê hệ thống

### Step 4: Error Testing
Test các trường hợp lỗi:
- **Unauthorized Request**: Test không có token
- **Invalid Token**: Test token không hợp lệ
- **Invalid Endpoint**: Test endpoint không tồn tại

## 📊 Expected Responses

### Health Check
```json
{
  "status": "healthy",
  "timestamp": "2024-09-17T14:30:00Z",
  "database": "connected",
  "service": "api-service"
}
```

### Login Success
```json
{
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...",
  "token_type": "bearer"
}
```

### User Information
```json
{
  "id": 1,
  "device_id": "test-device-001",
  "is_active": true,
  "last_seen": "2024-09-17T14:30:00Z",
  "device_info": {...},
  "app_version": "1.0.0",
  "preferred_language": "en",
  "timezone": "UTC",
  "total_packages_sent": 0,
  "total_issues_detected": 0,
  "created_at": "2024-09-17T14:30:00Z",
  "updated_at": "2024-09-17T14:30:00Z"
}
```

### Road Issues List
```json
{
  "items": [],
  "total": 0,
  "skip": 0,
  "limit": 10
}
```

## 🔧 Environment Variables

| Variable | Description | Default Value |
|----------|-------------|---------------|
| `base_url` | API base URL | `http://localhost:8000` |
| `access_token` | JWT access token | Auto-generated |
| `device_id` | Device identifier | `test-device-001` |
| `user_id` | User identifier | Auto-generated |
| `api_version` | API version | `v1` |

## 🐛 Troubleshooting

### Common Issues

#### 1. Connection Refused
```
Error: connect ECONNREFUSED 127.0.0.1:8000
```
**Solution**: Đảm bảo API service đang chạy trên port 8000

#### 2. Database Connection Error
```json
{
  "status": "unhealthy",
  "database": "disconnected"
}
```
**Solution**: Khởi động PostgreSQL database

#### 3. 401 Unauthorized
```json
{
  "detail": "Could not validate credentials"
}
```
**Solution**: Chạy **Device Login** request trước để lấy token

#### 4. 500 Internal Server Error
```json
{
  "detail": "Database connection failed"
}
```
**Solution**: Kiểm tra database connection và restart API service

### Debug Steps

1. **Check API Service Status**
   ```bash
   curl http://localhost:8000/health
   ```

2. **Check Database Connection**
   ```bash
   docker-compose -f docker-compose.microservices.yml ps postgres
   ```

3. **Check API Logs**
   ```bash
   docker-compose -f docker-compose.microservices.yml logs api-service
   ```

## 📈 Performance Testing

### Load Testing với Postman
1. Tạo **Collection Runner**
2. Set iterations: 100
3. Set delay: 100ms
4. Chạy test và xem kết quả

### Expected Performance
- **Response Time**: < 500ms
- **Success Rate**: > 95%
- **Concurrent Users**: 50+

## 🔐 Security Testing

### Test Cases
1. **SQL Injection**: Test với malicious input
2. **XSS**: Test với script tags
3. **Token Expiry**: Test với expired tokens
4. **Rate Limiting**: Test với nhiều requests

### Security Headers
Kiểm tra các headers:
- `X-Content-Type-Options: nosniff`
- `X-Frame-Options: DENY`
- `X-XSS-Protection: 1; mode=block`

## 📝 Test Reports

### Generate Report
1. Chạy **Collection Runner**
2. Export results as JSON/CSV
3. Analyze performance metrics

### Key Metrics
- **Response Time**: Average, min, max
- **Success Rate**: Percentage of successful requests
- **Error Rate**: Percentage of failed requests
- **Throughput**: Requests per second

## 🚀 Next Steps

Sau khi test xong API:
1. **Frontend Integration**: Sử dụng API endpoints trong React app
2. **Mobile Integration**: Sử dụng API endpoints trong Android app
3. **ML Service Integration**: Kết nối với ML service
4. **Production Deployment**: Deploy lên production environment

## 📞 Support

Nếu gặp vấn đề:
1. Check logs trong terminal
2. Kiểm tra database connection
3. Verify API service status
4. Check Postman console for errors

---

**Happy Testing! 🎉**
