pipeline {
  agent any
  stages {
    stage('Validar') {
      steps {
        sh 'bash scripts/comprobar.sh'
      }
    }
  }
  post {
    success { echo 'Web de estado validada' }
    failure { echo 'La validacion ha fallado. Revisa el registro.' }
  }
}
