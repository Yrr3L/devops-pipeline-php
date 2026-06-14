// pipeline {
//     agent any

//     stages {
//         stage('1. Checkout Code') {
//             steps {
//                 echo 'Memicu otomatisasi... Menarik kode terbaru dari repositori GitHub.'
//             }
//         }
//         stage('2. Sintaks Check (Testing)') {
//             steps {
//                 echo 'Melakukan simulasi pengujian kode PHP dan analisis keamanan dasar.'
//             }
//         }
//         stage('3. Proses Deployment') {
//             steps {
//                 echo 'Aplikasi berhasil diverifikasi! Mendeploy kode ke server target.'
//                 echo 'Aplikasi kini sudah aktif dan dapat diakses oleh pengguna.'
//             }
//         }
//     }
//     post {
//         success {
//             echo 'Laporan: Seluruh tahapan Pipeline berhasil dieksekusi tanpa error!'
//         }
//         failure {
//             echo 'Peringatan: Terjadi kesalahan pada tahapan Pipeline. Memulai mitigasi.'
//         }
//     }
// }


pipeline {
    agent any

    stages {
        stage('1. Checkout Code') {
            steps {
                echo 'Menarik kode terbaru dari GitHub...'
                checkout scm
            }
        }
        
        stage('2. Build Docker Image') {
            steps {
                echo 'Membangun Docker Image untuk Aplikasi PHP...'
                // Melakukan build image dengan nama 'web-php-beta'
                sh 'docker build -t web-php-beta .'
            }
        }
        
        stage('3. Automated Deployment') {
            steps {
                echo 'Membersihkan kontainer lama jika ada, dan menjalankan website baru...'
                // || true digunakan agar pipeline tidak error jika kontainer lama belum ada
                sh 'docker rm -f website_live_beta || true' 
                
                // Menjalankan kontainer baru di port 8081 server host
                sh 'docker run -d -p 8081:80 --name website_live_beta web-php-beta'
            }
        }
    }
    
    post {
        success {
            echo 'Sukses: Website telah diperbarui dan live di port 8081!'
        }
        failure {
            echo 'Gagal: Terjadi kesalahan pada pipeline. Periksa Console Output.'
        }
    }
}