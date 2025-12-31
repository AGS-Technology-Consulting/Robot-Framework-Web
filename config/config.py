"""
Framework Configuration
Central configuration for Robot Framework
"""

import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

class Config:
    """Framework configuration settings"""
    
    # Application Configuration
    BASE_URL = os.getenv('BASE_URL', 'https://the-internet.herokuapp.com')
    
    # Browser Configuration
    BROWSER = os.getenv('BROWSER', 'chrome')
    HEADLESS = os.getenv('HEADLESS', 'true').lower() == 'true'
    
    # Timeouts (in seconds)
    IMPLICIT_WAIT = int(os.getenv('IMPLICIT_WAIT', '10'))
    EXPLICIT_WAIT = int(os.getenv('EXPLICIT_WAIT', '30'))
    PAGE_LOAD_TIMEOUT = int(os.getenv('PAGE_LOAD_TIMEOUT', '60'))
    
    # Screenshot Configuration
    SCREENSHOT_ON_FAILURE = os.getenv('SCREENSHOT_ON_FAILURE', 'true').lower() == 'true'
    SCREENSHOT_DIR = os.getenv('SCREENSHOT_DIR', 'screenshots')
    
    # Test Data
    VALID_USERNAME = os.getenv('VALID_USERNAME', 'tomsmith')
    VALID_PASSWORD = os.getenv('VALID_PASSWORD', 'SuperSecretPassword!')
    INVALID_USERNAME = 'invaliduser'
    INVALID_PASSWORD = 'wrongpassword'
    
    # API Configuration (Jenkins Integration)
    API_ENABLED = os.getenv('JENKINS_URL') is not None or os.getenv('BUILD_NUMBER') is not None
    API_BASE_URL = os.getenv('API_BASE_URL', 'https://unsobering-maribeth-hokey.ngrok-free.dev')
    API_TOKEN = os.getenv('API_TOKEN', 'D_YIqZ4D0tYVgFTWKEaRVImEpiq3vzZkOB40lKDDSRk')
    ORG_ID = os.getenv('ORG_ID', '374060a8-925c-49aa-8495-8a823949f3e0')
    CREATED_BY = os.getenv('CREATED_BY', 'c9279b2d-701c-48eb-9122-fbeae465771c')
    
    # Jenkins Configuration
    IS_JENKINS = os.getenv('JENKINS_URL') is not None
    BUILD_NUMBER = os.getenv('BUILD_NUMBER', '')
    BUILD_URL = os.getenv('BUILD_URL', '')
    JOB_NAME = os.getenv('JOB_NAME', 'Robot-Framework')
    GIT_BRANCH = os.getenv('GIT_BRANCH', 'main')
    GIT_COMMIT = os.getenv('GIT_COMMIT', '')
    
    # Reports Configuration
    REPORTS_DIR = os.getenv('REPORTS_DIR', 'reports')
    LOG_LEVEL = os.getenv('LOG_LEVEL', 'INFO')

# Create singleton instance
config = Config()
