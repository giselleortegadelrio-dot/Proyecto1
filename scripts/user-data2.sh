#!/bin/bash

dnf install -y nginx

systemctl enable --now nginx

cat > /usr/share/nginx/html/index.html <<HTML
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Librería Tinta CLI</title>
</head>
<body>

<h1>Librería Tinta</h1>

<p>Servidor desplegado desde AWS CLI.</p>

<p>Proyecto 1 - Nivel avanzado</p>

</body>
</html>
HTML
