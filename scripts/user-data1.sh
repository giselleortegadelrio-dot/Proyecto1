#!/bin/bash

dnf install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /usr/share/nginx/html/index.html <<EOF
<!DOCTYPE html>
<html lang="es">
    <head>
    <meta charset="UTF-8">
        <title>Librería Tinta</title>
    </head>
    <body>
        <h1>Librería Tinta</h1>
        <p>Bienvenido a la web de nuestra librería.</p>
        <p>Horario: Lunes a sábado de 9:00 a 20:00</p>
        <p>Dirección: Calle Mayor 12, Alicante</p>
        <p>Libro recomendado: Don Quijote de la Mancha</p>
        <hr>
        <p>Desplegado por Giselle Ortega del Río</p>
    </body>
</html>
EOF