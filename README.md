# Robot Framework Web Automation

Professional test automation framework using Robot Framework with Selenium Library and Jenkins integration.

## 🚀 Features

- ✅ **Robot Framework** - Keyword-driven testing approach
- ✅ **SeleniumLibrary** - Web automation with Selenium
- ✅ **Page Object Model** - Resource files for maintainability
- ✅ **API Integration** - Jenkins pipeline tracking
- ✅ **Custom Libraries** - Python-based helper libraries
- ✅ **Beautiful Reports** - HTML reports with screenshots
- ✅ **Headless Mode** - Fast test execution
- ✅ **CI/CD Ready** - Jenkins pipeline included
- ✅ **Tag-based Execution** - Run smoke, regression, or all tests

## 📁 Project Structure

```
Robot-Framework-Web/
├── tests/                  # Test suites
│   └── Login.robot
├── resources/              # Resource files (Page Objects)
│   ├── Common.robot
│   └── LoginPage.robot
├── libraries/              # Custom Python libraries
│   └── APIHelper.py
├── config/                 # Configuration
│   └── config.py
├── data/                   # Test data files
├── reports/                # Test reports (auto-generated)
├── screenshots/            # Screenshots on failure
├── logs/                   # Test logs
├── requirements.txt        # Python dependencies
├── Jenkinsfile            # CI/CD pipeline
└── README.md              # This file
```

## 🛠️ Prerequisites

- Python >= 3.8
- pip (Python package manager)
- Chrome browser

## 📦 Installation

### 1. Clone Repository
```bash
git clone <repository-url>
cd Robot-Framework-Web
```

### 2. Install Dependencies
```bash
pip install -r requirements.txt
```

### 3. Verify Installation
```bash
robot --version
```

## 🧪 Running Tests

### Run All Tests
```bash
robot tests/
```

### Run Specific Suite
```bash
robot tests/Login.robot
```

### Run Tests by Tags
```bash
# Smoke tests only
robot --include smoke tests/

# Regression tests only
robot --include regression tests/

# Exclude specific tags
robot --exclude negative tests/
```

### Run in Headed Mode
```bash
robot --variable HEADLESS:false tests/
```

### Run with Different Browser
```bash
robot --variable BROWSER:firefox tests/
```

### Custom Output Directory
```bash
robot --outputdir reports tests/
```

## 📊 Reports

After test execution, Robot Framework generates:
- **report.html** - High-level test report
- **log.html** - Detailed execution log
- **output.xml** - Machine-readable results

Open reports:
```bash
open reports/report.html
```

## 🎯 Test Cases

| ID | Test Name | Tags | Description |
|----|-----------|------|-------------|
| TC-01 | Verify Login Page Elements | smoke, ui-validation | Verify all page elements |
| TC-02 | Login With Valid Credentials | smoke, positive | Successful login |
| TC-03 | Login With Invalid Username | smoke, negative | Login failure test |
| TC-04 | Login With Invalid Password | regression, negative | Login failure test |
| TC-05 | Login With Empty Credentials | smoke, validation | Validation test |
| TC-06 | Logout Functionality | regression, positive | Logout test |

## 🔧 Configuration

Edit `config/config.py` to modify:
- Application URL
- Browser settings
- Timeouts
- API configuration
- Test data

Environment variables can override config:
```bash
export BASE_URL="https://your-app.com"
export BROWSER="firefox"
export HEADLESS="false"
robot tests/
```

## 📝 Writing Tests

### Test File Structure
```robot
*** Settings ***
Resource         ../resources/Common.robot
Resource         ../resources/LoginPage.robot
Suite Setup      Suite Setup
Suite Teardown   Suite Teardown
Test Setup       Test Setup
Test Teardown    Test Teardown

*** Test Cases ***
My Test Case
    [Documentation]    Description of the test
    [Tags]    smoke    positive
    Open Login Page
    Perform Login    username    password
    Verify Login Successful
```

### Creating Resource Files
```robot
*** Settings ***
Library          SeleniumLibrary

*** Variables ***
${ELEMENT}    id:my-element

*** Keywords ***
My Custom Keyword
    [Documentation]    Keyword description
    [Arguments]    ${arg1}    ${arg2}
    Click Element    ${ELEMENT}
```

## 🚀 Jenkins Integration

### Setup
1. Create Pipeline job in Jenkins
2. Point to repository
3. Jenkins will detect Jenkinsfile
4. Configure parameters:
   - TEST_SUITE (all/smoke/regression)
   - BROWSER_TYPE (chrome/firefox)
   - HEADLESS_MODE (true/false)

### API Integration
The framework automatically tracks execution in Jenkins:
- API-1: Create Pipeline Run (before tests)
- API-3: Create Test Case (after each test)
- API-4: Update Pipeline Run (after tests)

Configure API settings in `config/config.py`.

## 📚 Robot Framework Keywords

### Common Keywords
- `Suite Setup` - Initialize test suite
- `Suite Teardown` - Cleanup after suite
- `Test Setup` - Setup before each test
- `Test Teardown` - Cleanup after each test

### Login Page Keywords
- `Open Login Page` - Navigate to login
- `Enter Username` - Input username
- `Enter Password` - Input password
- `Click Login Button` - Click login
- `Perform Login` - Complete login flow
- `Verify Login Successful` - Assert success
- `Click Logout` - Logout action

## 🐛 Troubleshooting

### Robot command not found
```bash
pip install --upgrade robotframework
```

### Browser driver issues
```bash
pip install --upgrade selenium
```

### Python module not found
```bash
pip install -r requirements.txt
```

### Tests failing in headless mode
```bash
robot --variable HEADLESS:false tests/
```

## 📖 Resources

- [Robot Framework User Guide](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html)
- [SeleniumLibrary Documentation](https://robotframework.org/SeleniumLibrary/)
- [Robot Framework Builtin Library](https://robotframework.org/robotframework/latest/libraries/BuiltIn.html)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📄 License

MIT License

## 👤 Author

**Pravin - AGS Technology Consulting**

---

**Happy Testing with Robot Framework! 🤖**
