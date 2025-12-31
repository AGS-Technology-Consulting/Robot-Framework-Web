"""
API Helper Library
Tracks test execution in Jenkins
Simplified version without config module dependency
"""

import os
import requests
import time
from datetime import datetime
from robot.api import logger

class APIHelper:
    """Custom Robot Framework library for API integration"""
    
    ROBOT_LIBRARY_SCOPE = 'GLOBAL'
    
    def __init__(self):
        # Get configuration from environment variables
        self.is_jenkins = os.getenv('JENKINS_URL') is not None or os.getenv('BUILD_NUMBER') is not None
        self.pipeline_run_id = None
        self.test_results = []
        self.test_start_time = None
        self.suite_start_time = time.time()
        
        # API Configuration
        self.api_base_url = os.getenv('API_BASE_URL', 'https://unsobering-maribeth-hokey.ngrok-free.dev')
        self.api_token = os.getenv('API_TOKEN', 'D_YIqZ4D0tYVgFTWKEaRVImEpiq3vzZkOB40lKDDSRk')
        self.org_id = os.getenv('ORG_ID', '374060a8-925c-49aa-8495-8a823949f3e0')
        self.created_by = os.getenv('CREATED_BY', 'c9279b2d-701c-48eb-9122-fbeae465771c')
        
        # Jenkins Configuration
        self.build_number = os.getenv('BUILD_NUMBER', '')
        self.build_url = os.getenv('BUILD_URL', '')
        self.job_name = os.getenv('JOB_NAME', 'Robot-Framework')
        self.git_branch = os.getenv('GIT_BRANCH', 'main')
        self.git_commit = os.getenv('GIT_COMMIT', '')
        
        self.headers = {
            'Content-Type': 'application/json',
            'Authorization': f'Bearer {self.api_token}'
        }
        
        if not self.is_jenkins:
            logger.info('⚠️  Local run detected - Skipping API calls')
    
    def before_all_tests(self):
        """API-1: Create Pipeline Run (Before All Tests)"""
        if not self.is_jenkins:
            return None
        
        try:
            logger.info('\n' + '=' * 63)
            logger.info('📡 API-1: Creating Pipeline Run')
            logger.info('=' * 63)
            
            payload = {
                'name': f'{self.job_name} - Build #{self.build_number}',
                'repo_name': 'Robot-Framework-Web',
                'environment': 'qa',
                'org': self.org_id,
                'created_by': self.created_by,
                'build_number': int(self.build_number) if self.build_number else 0,
                'build_url': self.build_url,
                'git_branch': self.git_branch,
                'git_commit': self.git_commit,
                'status': 'running',
                'started_at': datetime.now().isoformat()
            }
            
            response = requests.post(
                f'{self.api_base_url}/api/pipeline-runs/',
                json=payload,
                headers=self.headers,
                timeout=10
            )
            
            if response.status_code in [200, 201] and response.json().get('id'):
                self.pipeline_run_id = response.json()['id']
                logger.info('✅ API-1 SUCCESS: Pipeline Run Created')
                logger.info(f'🆔 Pipeline Run ID: {self.pipeline_run_id}')
            
            logger.info('=' * 63 + '\n')
            return response.json()
        
        except Exception as e:
            logger.error(f'❌ API-1 ERROR: {str(e)}')
            return None
    
    def mark_test_start(self):
        """Mark the start time of a test"""
        self.test_start_time = time.time()
    
    def after_each_test(self, test_name, status, error_message=None):
        """API-3: Create Test Case (After Each Test)"""
        if not self.is_jenkins or not self.pipeline_run_id:
            return None
        
        duration = int((time.time() - self.test_start_time) * 1000)
        
        test_result = {
            'name': test_name,
            'status': status,
            'errorMessage': error_message,
            'duration': duration
        }
        
        self.test_results.append(test_result)
        
        try:
            payload = {
                'pipeline_run': self.pipeline_run_id,
                'name': test_name,
                'status': status.lower(),
                'error_message': error_message or None,
                'duration': duration,
                'started_at': datetime.fromtimestamp(self.test_start_time).isoformat(),
                'completed_at': datetime.now().isoformat()
            }
            
            requests.post(
                f'{self.api_base_url}/api/test-cases/',
                json=payload,
                headers=self.headers,
                timeout=10
            )
            
            logger.info(f'API-3: Test case created - {test_name} ({status})')
            return payload
        
        except Exception as e:
            logger.error(f'❌ API-3 ERROR: {str(e)}')
            return None
    
    def after_all_tests(self):
        """API-4: Update Pipeline Run (After All Tests)"""
        if not self.is_jenkins or not self.pipeline_run_id:
            return None
        
        try:
            logger.info('\n' + '=' * 63)
            logger.info('📡 API-4: Updating Pipeline Run')
            logger.info('=' * 63)
            
            total_duration = int((time.time() - self.suite_start_time) * 1000)
            passed_count = sum(1 for t in self.test_results if t['status'] == 'PASSED')
            failed_count = sum(1 for t in self.test_results if t['status'] == 'FAILED')
            total_count = len(self.test_results)
            
            overall_status = 'failed' if failed_count > 0 else 'passed'
            
            payload = {
                'status': overall_status,
                'completed_at': datetime.now().isoformat(),
                'total_tests': total_count,
                'passed_tests': passed_count,
                'failed_tests': failed_count,
                'duration': total_duration
            }
            
            requests.patch(
                f'{self.api_base_url}/api/pipeline-runs/{self.pipeline_run_id}/',
                json=payload,
                headers=self.headers,
                timeout=10
            )
            
            logger.info('✅ API-4 SUCCESS: Pipeline Run Updated')
            logger.info(f'📊 Total: {total_count} | ✅ {passed_count} | ❌ {failed_count}')
            logger.info('=' * 63 + '\n')
            
            return payload
        
        except Exception as e:
            logger.error(f'❌ API-4 ERROR: {str(e)}')
            return None
