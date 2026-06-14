# Menggunakan image resmi PHP yang sudah dilengkapi web server Apache
FROM php:8.2-apache

# Menyalin file index.php dari repositori ke dalam folder web server di kontainer
COPY index.php /var/www/html/

# Membuka port 80 (port standar web) di dalam kontainer
EXPOSE 80