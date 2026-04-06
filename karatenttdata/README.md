# Karate Clockify API Test Suite

This project contains a comprehensive test automation suite for the Clockify API using Karate DSL.

## Project Structure

```
src/test/java/
├── bdd/
│   ├── TestRunner.java          # Main test runner (JUnit5)
│   ├── ClockifyTest.java        # Clockify-specific parallel runner
│   ├── ExamplesTest.java        # Examples parallel runner
│   ├── UsersRunner.java         # Legacy users runner
│   ├── clockify/                # Clockify API features
│   │   ├── setup/
│   │   ├── timeEntries/
│   │   └── user/
│   ├── examples/                # Example features
│   └── restfull/                # REST API features
├── data/                        # Test data files
├── token/                       # Token generation features
└── utils/                       # JavaScript utilities
```

## Test Runners

### 1. TestRunner.java (Main Runner)
- Uses Karate JUnit5 integration
- Supports environment and tag configuration via system properties
- Runs all features in the `bdd` package

### 2. ClockifyTest.java (Parallel Runner)
- Uses Karate Runner API for parallel execution
- Specifically runs Clockify API features with `@clockify` tag
- Executes 5 threads in parallel
- **Note**: Currently has configuration loading issues with karate-config.js in parallel mode

### 3. ExamplesTest.java (Examples Runner)
- Runs example features in parallel
- Good for testing basic Karate functionality

## Execution

### Using Maven

```bash
# Run all tests with default environment (dev)
mvn test

# Run with specific environment
mvn test -Dkarate.env=cert

# Run with tags
mvn test -Dkarate.tags="@smoke"

# Run Clockify tests only
mvn test -Dtest=ClockifyTest

# Run examples only
mvn test -Dtest=ExamplesTest
```

### Using Scripts

#### Linux/Mac
```bash
# Run all tests
./run-tests.sh

# Run with environment
KARATE_ENV=cert ./run-tests.sh

# Run with tags
KARATE_TAGS="@smoke" ./run-tests.sh
```

#### Windows
```batch
# Run all tests
run-tests.bat

# Run with environment
set KARATE_ENV=cert
run-tests.bat

# Run with tags
set KARATE_TAGS=@smoke
run-tests.bat
```

## Environments

- **dev**: Development environment
- **cert**: Certification environment

## Tags

- `@smoke`: Basic functionality tests
- `@regression`: Full regression tests
- `@getUser`: User-related tests
- `@timeEntries`: Time entries CRUD tests
- `@setup`: Setup and configuration tests

## Features

### Clockify API
- User management
- Time entries CRUD operations
- Workspace setup

### Utilities
- Dynamic data generation (`timeEntryData.js`)
- Token generation
- Schema validation

## Reports

Test reports are generated in `target/karate-reports/`:
- `karate-summary.html`: Main summary report
- `karate-timeline.html`: Execution timeline
- Individual feature reports

## Configuration

- `karate-config.js`: Global configuration
- `headers.json`: API headers and authentication
- JSON schemas for response validation