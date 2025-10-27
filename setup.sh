#!/bin/bash

# Food Label Analyzer - Automated Setup for Friend's Mac
# This script will install MySQL and set up the database automatically

echo "🍎 Food Label Analyzer - Friend's Mac Setup"
echo "==========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}❌${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

# Check if we're on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    print_error "This script is designed for macOS only"
    exit 1
fi

print_info "Starting setup for macOS..."

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    print_warning "Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for current session
    if [[ -f "/opt/homebrew/bin/brew" ]]; then
        export PATH="/opt/homebrew/bin:$PATH"
    elif [[ -f "/usr/local/bin/brew" ]]; then
        export PATH="/usr/local/bin:$PATH"
    fi
    
    print_status "Homebrew installed successfully"
else
    print_status "Homebrew is already installed"
fi

# Check if MySQL is installed
if ! command -v mysql &> /dev/null; then
    print_warning "MySQL not found. Installing MySQL..."
    brew install mysql
    print_status "MySQL installed successfully"
else
    print_status "MySQL is already installed"
fi

# Start MySQL service
print_info "Starting MySQL service..."
brew services start mysql

# Wait a moment for MySQL to start
sleep 3

# Check if MySQL is running
if ! brew services list | grep mysql | grep started > /dev/null; then
    print_error "Failed to start MySQL service"
    print_info "Try running: brew services start mysql"
    exit 1
fi

print_status "MySQL service is running"

# Set up MySQL root password
print_info "Setting up MySQL root password..."

# Try to connect without password first
if mysql -u root -e "SELECT 1;" &> /dev/null; then
    print_info "MySQL root user has no password. Setting password to 'gundu'..."
    mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY 'gundu'; FLUSH PRIVILEGES;"
    print_status "MySQL root password set to 'gundu'"
else
    print_info "MySQL root user already has a password"
    print_warning "If you get connection errors, you may need to update config.properties with your MySQL password"
fi

# Test MySQL connection
print_info "Testing MySQL connection..."
if mysql -u root -pgundu -e "SELECT VERSION();" &> /dev/null; then
    print_status "MySQL connection successful"
else
    print_error "MySQL connection failed"
    print_info "Please check your MySQL password and update config.properties if needed"
    exit 1
fi

# Check if database setup script exists
if [[ ! -f "database/setup.sh" ]]; then
    print_error "Database setup script not found"
    print_info "Make sure you're running this from the FoodAnalyzer project directory"
    exit 1
fi

# Make setup script executable
chmod +x database/setup.sh

# Run database setup
print_info "Setting up database schema and seed data..."
if ./database/setup.sh; then
    print_status "Database setup completed successfully"
else
    print_error "Database setup failed"
    print_info "Try running manually: ./database/setup.sh"
    exit 1
fi

# Test database
print_info "Testing database setup..."
if [[ -f "check_database.sh" ]]; then
    chmod +x check_database.sh
    if ./check_database.sh; then
        print_status "Database test passed"
    else
        print_warning "Database test failed, but setup may still be working"
    fi
fi

# Check Java installation
print_info "Checking Java installation..."
if command -v java &> /dev/null; then
    JAVA_VERSION=$(java -version 2>&1 | head -n 1)
    print_status "Java is installed: $JAVA_VERSION"
else
    print_warning "Java not found. Installing OpenJDK 11..."
    brew install openjdk@11
    
    # Add to PATH
    echo 'export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"' >> ~/.zshrc
    export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"
    print_status "Java installed and added to PATH"
fi

# Final verification
echo ""
echo "=========================================="
print_status "Setup completed successfully!"
echo ""
print_info "Next steps:"
echo "1. Run the application: ./run.sh"
echo "2. If you get database errors, check config.properties"
echo "3. For image analysis, add your Gemini API key to config.properties"
echo ""
print_info "Database credentials:"
echo "  Username: root"
echo "  Password: gundu"
echo "  Database: food_analyzer"
echo ""
print_info "To start MySQL manually: brew services start mysql"
print_info "To stop MySQL: brew services stop mysql"
echo ""
echo "🍎 Enjoy your Food Label Analyzer!"