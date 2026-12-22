pipeline {
  agent any
  stages {
    stage('Validar') {
      steps {
        sh 'bash scripts/comprobar.sh'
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
