#!/bin/bash

# Setup script for database optimization project

echo "=========================================="
echo "Database Optimization Project Setup"
echo "=========================================="

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "Error: Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "Error: Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo ""
echo "1. Creating .env file (if not exists)..."
if [ ! -f .env ]; then
    if [ -f .env.example ]; then
        cp .env.example .env
        echo "   Created .env from .env.example"
        echo "   Please edit .env to set your password"
    else
        echo "   .env.example not found, using default values"
    fi
else
    echo "   .env file already exists"
fi

echo ""
echo "2. Starting Docker containers..."
docker-compose up -d

echo ""
echo "3. Waiting for database to be ready..."
sleep 5

echo ""
echo "=========================================="
echo "Setup complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. Connect to database:"
echo "     docker exec -it db_optimization_postgres psql -U postgres -d music_db"
echo ""
echo "  2. Run queries:"
echo "     \\i queries/th1_where_simple.sql"
echo "     \\i queries/th1_where_complex.sql"
echo "     \\i queries/th1_where_optimize.sql"
echo "     (và các file khác trong thư mục queries/)"
echo ""
echo "To stop the database: docker-compose down"
echo ""
