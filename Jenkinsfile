pipeline {
  agent any
  environment {
    TOKEN_ESTADO = credentials('token-estado')
  }
  stages {
    stage('Validar') {
      steps {
        sh 'bash scripts/comprobar.sh'
        sh 'test -n "$TOKEN_ESTADO"'
      }
    }
    stage('Publicar') {
      steps {
        sh 'cp sitio/index.html sitio/estilos.css /var/www/html/estado/'
      }
    }
  }
  post {
    success { echo 'Web de estado validada' }
    failure { echo 'La validacion ha fallado. Revisa el registro.' }
  }
}
