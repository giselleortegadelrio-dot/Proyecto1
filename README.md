# Proyecto 1 - Mi web en AWS

**Autora:** Giselle Ortega del Río

## 1. Descripción del proyecto

En este proyecto se ha desplegado una página web estática denominada **Librería Tinta** utilizando servicios de AWS.

La infraestructura está compuesta por una VPC propia, una subred pública, instancias EC2 con Amazon Linux 2023 y un servidor web Nginx.

## 2. Diagrama de arquitectura

La arquitectura está formada por una VPC llamada `libreria-vpc`, una subred pública denominada `libreria-publica`, un Internet Gateway, una tabla de rutas pública, un grupo de seguridad y una instancia EC2 donde se ejecuta Nginx.

![Diagrama de arquitectura](img/arquitectura.png)

## 3. B1. Configuración de red

### 3.1. VPC

Se ha creado una VPC denominada `libreria-vpc` con el siguiente rango de direcciones:

- CIDR: `10.0.0.0/16`

![Configuración de la VPC](img/vpc.png)

### 3.2. Subred pública

Se ha creado una subred pública denominada `libreria-publica`.

- CIDR: `10.0.1.0/24`

![Configuración de la subred pública](img/subred-publica.png)

### 3.3. Asignación automática de IP pública

Se ha habilitado la asignación automática de direcciones IPv4 públicas para las instancias de la subred.

![Asignación automática de IP pública](img/ip-publica.png)

### 3.4. Internet Gateway

Se ha creado y asociado a la VPC un Internet Gateway denominado `libreria-igw` para permitir la comunicación con Internet.

![Internet Gateway](img/internet-gateway.png)

### 3.5. Tabla de rutas

Se ha configurado una tabla de rutas denominada `libreria-rt-publica`.

Contiene las siguientes rutas:

| Destino | Objetivo |
|---|---|
| 10.0.0.0/16 | local |
| 0.0.0.0/0 | Internet Gateway |

![Tabla de rutas](img/tabla-rutas.png)

### 3.6. ¿Por qué la subred es pública?

La subred `libreria-publica` está asociada a una tabla de rutas que contiene una ruta por defecto (`0.0.0.0/0`) hacia el Internet Gateway.

Además, las instancias lanzadas en esta subred reciben una dirección IP pública, permitiendo el acceso desde Internet.

## 4. B2. Seguridad

### 4.1. Grupo de seguridad

Se ha creado un grupo de seguridad denominado `libreria-web-sg`.

Las reglas de entrada configuradas son:

| Servicio | Puerto | Origen |
|---|---|---|
| HTTP | 80 | 0.0.0.0/0 |
| SSH | 22 | Mi IP |

![Grupo de seguridad](img/grupo-seguridad.png)

### 4.2. ¿Por qué SSH solo está abierto a mi IP?

El acceso SSH se ha restringido únicamente a mi dirección IP para aumentar la seguridad del servidor. De esta forma, se reduce la exposición frente a accesos no autorizados.

## 5. B3. Servidor web

### 5.1. Script de despliegue

Durante el arranque de la instancia se ejecuta un script User Data que instala y configura automáticamente Nginx.

![Configuración de User Data](img/user-data.png)

### 5.2. Instancia EC2

Características principales:

- Nombre: `libreria-web`
- Sistema operativo: Amazon Linux 2023
- Tipo de instancia: `t3.micro`
- Servidor web: Nginx

![Instancia EC2](img/instancia-ec2.png)

### 5.3. Página desplegada

Se ha desplegado correctamente la página web estática Librería Tinta.

URL de acceso: http://44.204.18.41

![Página Librería Tinta](img/web-desplegada.png)

## 6. B4. Cálculo de costes

Se ha utilizado AWS Pricing Calculator para estimar el coste de una instancia EC2 Amazon Linux 2023 de tipo `t3.micro`, desplegada en la región `us-east-1` y funcionando 24 horas al día durante todo el mes.

- Coste mensual estimado: 3,80 USD.
- Coste anual estimado: 45,60 USD.
- Coste inicial: 0 USD.

![Estimación de costes](img/costes.png)

Enlace a la estimación:
https://calculator.aws/#/estimate?id=468ce5b4e4ce1434ff5438b19a5f739a13957edf

Para reducir el coste del proyecto se podría apagar la instancia cuando no esté en uso.

## 7. Uso de inteligencia artificial

Durante la realización del proyecto se ha utilizado Microsoft Copilot como herramienta de apoyo para resolver dudas relacionadas con la instalación de Nginx mediante User Data.

También se ha utilizado ChatGPT para generar el diagrama de arquitectura de AWS.

## 8. M1. DNS con Route 53

Se creó correctamente una zona privada de Route 53 llamada `libreria.lab`, asociada a la VPC `libreria-vpc`.

La VPC tiene habilitadas las opciones:

- Enable DNS Resolution.
- Enable DNS Hostnames.

![Zona hospedada de Route 53](img/route53.png)

### 8.1. Segunda instancia EC2

Se desplegó una segunda instancia EC2 para simular dos servidores web:

| Instancia | IP privada |
|---|---|
| libreria-web | 10.0.1.24 |
| libreria-web-2 | 10.0.1.88 |

### 8.2. DNS ponderado

Se prepararon dos registros DNS ponderados para el nombre `web.libreria.lab`:

- Servidor 1: `10.0.1.24` (peso 80).
- Servidor 2: `10.0.1.88` (peso 20).

![Configuración de DNS ponderado](img/dns-ponderado.png)

### 8.3. Actualización del coste

Se ha actualizado la estimación añadiendo:

- Una segunda instancia EC2 `t3.micro`.
- Una zona privada de Route 53.

Coste mensual actualizado: **8,10 USD**.

Enlace a la estimación:
https://calculator.aws/#/estimate?id=6bfd34d923214b2d41f3b1b621f3ce2422fc1dfc

## 9. Nivel avanzado: automatización con AWS CLI

Se automatizó el despliegue del servidor web utilizando AWS CLI desde CloudShell.

Se crearon los siguientes archivos:

- [user-data1.sh](scripts/user-data1.sh)
- [user-data2.sh](scripts/user-data2.sh)
- [desplegar.sh](scripts/desplegar.sh)

### 9.1. Ejecución del script

Se utilizó CloudShell para ejecutar el script de despliegue y automatizar la creación de los recursos necesarios.

![Ejecución del script en CloudShell](img/cloud-shell.png)

### 9.2. Página web final

URL generada: http://3.87.32.110

![Página final desplegada mediante AWS CLI](img/web-final.png)

## 10. Estructura del proyecto

```text
proyecto1/
│
├── README.md
│
├── img/
│   └── Capturas de pantalla del proyecto
│
└── scripts/
    ├── user-data1.sh
    ├── user-data2.sh
    └── desplegar.sh
```

---

**Proyecto 1 - Mi web en AWS**