pipeline {
  agent any

  environment {
    VENV_DIR = 'venv'
  }

  stages {
    stage('Checkout') {
      steps { checkout scm }
    }

    stage('Setup') {
      steps {
        dir('python-project') {
          sh '''
            python3 -m venv ${VENV_DIR}
            . ${VENV_DIR}/bin/activate
            pip install --upgrade pip
            if [ -f requirements.txt ]; then pip install -r requirements.txt; fi
          '''
        }
      }
    }

    stage('Test') {
      steps {
        dir('python-project') {
          sh '''
            . ${VENV_DIR}/bin/activate
            mkdir -p reports
            pytest --junitxml=reports/results.xml -q
          '''
        }
      }
      post {
        always {
          junit 'python-project/reports/results.xml'
        }
      }
    }

    stage('Package') {
      steps {
        dir('python-project') {
          sh '''
            . ${VENV_DIR}/bin/activate
            python -m pip install wheel || true
            python setup.py sdist bdist_wheel || true
          '''
          archiveArtifacts artifacts: 'python-project/dist/*/', allowEmptyArchive: true
        }
      }
    }
  }

  post {
    success { echo "Python pipeline success." }
    failure { echo "Python pipeline failed." }
  }
}