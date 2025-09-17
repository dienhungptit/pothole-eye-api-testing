#!/bin/bash

# PotholeEye API Service Startup Script for Testing
# Khởi động API service để test với Postman

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}=== $1 ===${NC}"
}

# Check if we're in the right directory
if [ ! -f "docker-compose.microservices.yml" ]; then
    print_error "Please run this script from the project root directory"
    exit 1
fi

print_header "Starting PotholeEye API Service for Testing"

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    print_error "Docker is not running. Please start Docker first."
    exit 1
fi

# Start PostgreSQL database
print_status "Starting PostgreSQL database..."
docker-compose -f docker-compose.microservices.yml up -d postgres

# Wait for database to be ready
print_status "Waiting for database to be ready..."
sleep 10

# Check database connection
print_status "Checking database connection..."
if docker-compose -f docker-compose.microservices.yml exec postgres pg_isready -U potholeeye; then
    print_success "Database is ready!"
else
    print_error "Database is not ready. Please check logs."
    exit 1
fi

# Start API service
print_status "Starting API service..."
docker-compose -f docker-compose.microservices.yml up -d api-service

# Wait for API service to be ready
print_status "Waiting for API service to be ready..."
sleep 5

# Check API service health
print_status "Checking API service health..."
if curl -s http://localhost:8000/health > /dev/null; then
    print_success "API service is ready!"
else
    print_warning "API service might not be ready yet. Please wait a moment."
fi

# Show service status
print_header "Service Status"
docker-compose -f docker-compose.microservices.yml ps

# Show API endpoints
print_header "Available API Endpoints"
echo "🌐 API Base URL: http://localhost:8000"
echo "📚 API Documentation: http://localhost:8000/docs"
echo "📖 ReDoc Documentation: http://localhost:8000/redoc"
echo "❤️  Health Check: http://localhost:8000/health"

# Show Postman collection info
print_header "Postman Testing"
echo "📁 Collection File: PotholeEye_API_Collection.postman_collection.json"
echo "🌍 Environment File: PotholeEye_Environment.postman_environment.json"
echo "📖 Testing Guide: API_TESTING_GUIDE.md"

# Show next steps
print_header "Next Steps"
echo "1. Import Postman collection and environment"
echo "2. Start with 'Health Check' request"
echo "3. Run 'Device Login' to get access token"
echo "4. Test other authenticated endpoints"

# Show logs command
print_header "View Logs"
echo "To view API service logs:"
echo "  docker-compose -f docker-compose.microservices.yml logs -f api-service"
echo ""
echo "To view database logs:"
echo "  docker-compose -f docker-compose.microservices.yml logs -f postgres"

# Show stop command
print_header "Stop Services"
echo "To stop all services:"
echo "  docker-compose -f docker-compose.microservices.yml down"

print_success "API service is ready for testing! 🚀"
