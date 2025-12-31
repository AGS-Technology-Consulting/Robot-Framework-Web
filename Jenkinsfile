/**
 * Jenkinsfile for Robot Framework
 * CI/CD Pipeline with API Integration
 */

pipeline {
    agent any

    options {
        buildDiscarder(logRotator(numToKeepStr: '30'))
        timestamps()
        timeout(time: 45, unit: 'MINUTES')
        disableConcurrentBuilds()
        ansiColor('xterm')
    }

    environment {
        // Python PATH configuration
        PATH = "/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${env.PATH}"
        PYTHONUNBUFFERED = '1'
        
        // Application Configuration
        BASE_URL = 'https://the-internet.herokuapp.com'
        BROWSER = 'chrome'
        HEADLESS = 'true'
        
        // Test Configuration
        TEST_ENV = 'qa'
        LOG_LEVEL = 'INFO'
    }

    parameters {
        choice(
            name: 'TEST_SUITE',
            choices: ['all', 'smoke', 'regression'],
            description: 'Test suite to execute'
        )
        choice(
            name: 'BROWSER_TYPE',
            choices: ['chrome', 'firefox'],
            description: 'Browser to run tests on'
        )
        booleanParam(
            name: 'HEADLESS_MODE',
            defaultValue: true,
            description: 'Run tests in headless mode'
        )
        booleanParam(
            name: 'CLEAN_BUILD',
            defaultValue: true,
            description: 'Clean previous reports before running'
        )
    }

    stages {
        stage('Checkout') {
            steps {
                script {
                    echo '🔄 Checking out code from repository...'
                    checkout scm
                    echo '✅ Code checked out successfully'
                    echo "📦 Branch: ${env.GIT_BRANCH ?: 'main'}"
                    echo "📝 Commit: ${env.GIT_COMMIT ?: 'N/A'}"
                }
            }
        }

        stage('Setup Environment') {
            steps {
                script {
                    echo '🔧 Setting up Python environment...'
                    sh '''
                        echo "Python version: $(python3 --version)"
                        echo "Pip version: $(pip3 --version)"
                        echo "Browser: ${BROWSER_TYPE}"
                        echo "Test Suite: ${TEST_SUITE}"
                        echo "Headless: ${HEADLESS_MODE}"
                    '''
                }
            }
        }

        stage('Install Dependencies') {
            steps {
                script {
                    echo '📦 Installing Python dependencies...'
                    sh '''
                        pip3 install --user -r requirements.txt
                        robot --version
                    '''
                    echo '✅ Dependencies installed successfully'
                }
            }
        }

        stage('Clean Previous Reports') {
            when {
                expression { return params.CLEAN_BUILD }
            }
            steps {
                script {
                    echo '🧹 Cleaning previous reports...'
                    sh '''
                        rm -rf reports/* || true
                        rm -rf screenshots/* || true
                        rm -rf logs/* || true
                    '''
                }
            }
        }

        stage('Run Robot Framework Tests') {
            steps {
                script {
                    echo '🧪 Running Robot Framework tests with API integration...'
                    
                    def headless = params.HEADLESS_MODE ? 'true' : 'false'
                    def browser = params.BROWSER_TYPE
                    def include_tags = ''
                    
                    // Set tags based on test suite
                    if (params.TEST_SUITE == 'smoke') {
                        include_tags = '--include smoke'
                    } else if (params.TEST_SUITE == 'regression') {
                        include_tags = '--include regression'
                    }
                    
                    sh """
                        export BROWSER=${browser}
                        export HEADLESS=${headless}
                        export BASE_URL=${BASE_URL}
                        export TEST_ENV=${TEST_ENV}
                        
                        robot --outputdir reports \\
                              --loglevel ${LOG_LEVEL} \\
                              --variable BROWSER:${browser} \\
                              --variable HEADLESS:${headless} \\
                              ${include_tags} \\
                              tests/ || true
                    """
                }
            }
            post {
                always {
                    archiveArtifacts artifacts: 'reports/**/*', allowEmptyArchive: true
                    archiveArtifacts artifacts: 'screenshots/**/*.png', allowEmptyArchive: true
                    
                    // Publish Robot Framework reports
                    robot(
                        outputPath: 'reports',
                        outputFileName: 'output.xml',
                        reportFileName: 'report.html',
                        logFileName: 'log.html',
                        passThreshold: 100.0,
                        unstableThreshold: 75.0,
                        onlyCritical: false
                    )
                }
            }
        }
    }

    post {
        always {
            script {
                echo '🧹 Cleaning up...'
                
                def testResults = [
                    suite: params.TEST_SUITE,
                    browser: params.BROWSER_TYPE,
                    headless: params.HEADLESS_MODE,
                    buildNumber: env.BUILD_NUMBER,
                    buildUrl: env.BUILD_URL
                ]
                
                echo "Test Results: ${testResults}"
                echo '✅ Cleanup completed'
            }
        }
        
        success {
            script {
                echo '✅ ========================================='
                echo '✅  PIPELINE COMPLETED SUCCESSFULLY'
                echo '✅ ========================================='
            }
            
            emailext(
                subject: "✅ SUCCESS: Robot Framework Tests - Build #${env.BUILD_NUMBER}",
                body: """
                    <h2>Robot Framework Test Execution Successful</h2>
                    <p><b>Test Suite:</b> ${params.TEST_SUITE}</p>
                    <p><b>Browser:</b> ${params.BROWSER_TYPE}</p>
                    <p><b>Headless Mode:</b> ${params.HEADLESS_MODE}</p>
                    <p><b>Build:</b> #${env.BUILD_NUMBER}</p>
                    <p><b>URL:</b> <a href="${env.BUILD_URL}">${env.BUILD_URL}</a></p>
                    <p><b>Reports:</b> <a href="${env.BUILD_URL}robot">View Report</a></p>
                """,
                to: '${DEFAULT_RECIPIENTS}',
                mimeType: 'text/html'
            )
        }
        
        failure {
            script {
                echo '❌ ========================================='
                echo '❌  PIPELINE FAILED'
                echo '❌ ========================================='
            }
            
            emailext(
                subject: "❌ FAILED: Robot Framework Tests - Build #${env.BUILD_NUMBER}",
                body: """
                    <h2>Robot Framework Test Execution Failed</h2>
                    <p><b>Test Suite:</b> ${params.TEST_SUITE}</p>
                    <p><b>Browser:</b> ${params.BROWSER_TYPE}</p>
                    <p><b>Build:</b> #${env.BUILD_NUMBER}</p>
                    <p><b>URL:</b> <a href="${env.BUILD_URL}">${env.BUILD_URL}</a></p>
                    <p><b>Console:</b> <a href="${env.BUILD_URL}console">${env.BUILD_URL}console</a></p>
                    <p>Check Robot reports and screenshots for details.</p>
                """,
                to: '${DEFAULT_RECIPIENTS}',
                mimeType: 'text/html'
            )
        }
    }
}
