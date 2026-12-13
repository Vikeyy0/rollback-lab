pipeline {
    agent any

    options {
        disableConcurrentBuilds()
    }

    parameters {
        choice(name: 'RELEASE',
               choices: ['docker-v1', 'docker-v2'])
    }

    stages {
        stage('Build') {
            steps {
                sh '''#!/bin/bash
set -eo pipefail
git archive "refs/tags/${RELEASE:-docker-v1}" app.py Dockerfile |
    docker build -t "rollback-lab:${RELEASE:-docker-v1}" -
'''
            }
        }

        stage('Deploy and Health Check') {
            steps {
                sh 'bash deploy.sh "rollback-lab:${RELEASE:-docker-v1}"'
            }
        }
    }
}
