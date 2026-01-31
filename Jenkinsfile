pipeline {
    agent any

    environment {
        DOCKER_AUTH = credentials('dockerhub-id')
        KUBECONFIG = '/var/jenkins_home/.kube/config'
    }

    stages {
        stage('Build Docker Image') {
            steps {
                sh 'docker build -t lord0q/simple-java-app:v2 .'
            }
        }

        stage('Test Image') {
            steps {
                sh 'docker run --rm --entrypoint java lord0q/simple-java-app:v2 -version'
            }
        }

        stage('Push to Docker Hub') {
            steps {
                sh 'echo $DOCKER_AUTH_PSW | docker login -u $DOCKER_AUTH_USR --password-stdin'
                sh 'docker push lord0q/simple-java-app:v2'
                sh 'docker logout'
            }
        }
        
        stage('Deploy to K8s') {
            steps {
                script {
                    sh 'sed -i "s|image: .*|image: lord0q/simple-java-app:v2|g" k8s/deployment.yaml'
                    
                    sh 'kubectl --kubeconfig=$KUBECONFIG apply -f k8s/ --insecure-skip-tls-verify'
                }
            }
        }
    }
}