pipeline {
    agent any

    tools {
        jdk 'jdk21'
        maven 'maven3'
    }

    stages {

        stage('Clone') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t exam1 .'
            }
        }

        stage('Deploy to Kubernetes') {
            steps {
                sh 'kubectl create deployment exam1 --image=exam1 '
                sh 'kubectl expose deployment exam1 --type=NodePort --port=8080'
            }
        }

    }
}
