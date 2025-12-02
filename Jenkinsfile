pipeline {
  agent any

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Compile') {
      steps {
        dir('java-project') {
          sh 'chmod +x scripts/compile.sh'
          sh './scripts/compile.sh'
        }
      }
    }

    stage('Run tests') {
      steps {
        dir('java-project') {
          sh 'chmod +x scripts/run_tests.sh'
          // run tests, this script will create reports/junit-results.xml
          sh './scripts/run_tests.sh'
        }
      }
      post {
        always {
          junit 'java-project/reports/junit-results.xml'
        }
      }
    }

    stage('Package Jar') {
      steps {
        dir('java-project') {
          sh 'chmod +x scripts/create_jar.sh'
          sh './scripts/create_jar.sh'
          archiveArtifacts artifacts: 'build/dist/*.jar', fingerprint: true
        }
      }
    }
  }

  post {
    success {
      echo 'Java pipeline succeeded'
    }
    failure {
      echo 'Java pipeline failed'
    }
  }
}