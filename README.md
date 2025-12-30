# Apache + PHP en Docker

Imagen Docker basada en `php:apache` que publica una web con soporte PHP y HTTPS.

## Características
- Apache + PHP
- Web con HTML y páginas PHP
- Página phpinfo()
- VirtualHost configurado
- SSL habilitado con certificados autofirmados

## Construcción de la imagen
docker build -t apache-php-roberto:1.0 .

## Ejecución del contenedor
docker run -d --name web1-apache \
  -p 8080:80 \
  -p 8443:443 \
  apache-php-roberto:1.0

## Acceso
- HTTP:  http://localhost:8080
- HTTPS: https://localhost:8443
