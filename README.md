# Práctica 3.4: Dockerizar una aplicación — Juego 2048

Este repositorio documenta el proceso de creación de una imagen Docker personalizada que sirve el juego **2048** a través de **Nginx**, su publicación en **Docker Hub** y su despliegue en un servidor.

---

## 📂 Estructura del Proyecto

```
2048/
├── dockerfile      # Definición de la imagen Docker
├── image.png       # Captura del resultado final
├── img/            # Imágenes del proceso paso a paso
└── README.md       # Este fichero
```

---

## 1. Primer Dockerfile de prueba

Antes de crear el dockerfile del juego, se practicó con un dockerfile básico basado en `ubuntu:24.04` que simplemente ejecuta un `echo "Hello World!"`. Se intentaron varias formas del comando `docker build` hasta dar con la sintaxis correcta:

```bash
docker build -t hola:1.0 .
```

![Construcción de imagen hola](img/image.png)

---

## 2. Verificación de la imagen y login en Docker Hub

Una vez construida la imagen, se comprobó con `docker images` y se inició sesión en Docker Hub mediante autenticación web:

```bash
docker images
docker login
```

![Imágenes y login](img/image2.png)

---

## 3. Retagging y push de la imagen de prueba

Tras el login, se reconstruyó la imagen con el tag de Docker Hub y se subió al registro:

```bash
docker build -t aperfer126/hola:1.0 .
docker push aperfer126/hola:1.0
```

![Push de aperfer126/hola](img/image3.png)

---

## 4. Imagen disponible en Docker Hub

Resultado del push: la imagen `aperfer126/hola` ya aparece en el perfil de Docker Hub.

![Docker Hub — repositorio hola](img/image4.png)

![Perfil Docker Hub](img/image5.png)

---

## 5. Dockerfile del juego 2048

Se creó un nuevo `dockerfile` que usa **Nginx** como servidor web y clona el repositorio del juego 2048 directamente durante la construcción de la imagen:

```dockerfile
FROM nginx:1.29.4

RUN apt update && \
    apt install -y git && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/josejuansanchez/2048.git /tmp/2048 && \
    cp -r /tmp/2048/* /usr/share/nginx/html/ && \
    rm -rf /tmp/2048
```

Se construyó y verificó la imagen:

```bash
docker build -t aperfer126/2048 .
docker images
```

![Build de la imagen 2048](img/image6.png)

---

## 6. Limpieza de contenedores previos

Antes de lanzar el nuevo contenedor se eliminaron los contenedores anteriores en ejecución:

```bash
docker ps
docker rm -f <id>
```

![Limpieza de contenedores](img/image7.png)

---

## 7. Push y ejecución del contenedor 2048

Se subió la imagen a Docker Hub y se arrancó el contenedor mapeando el puerto 80:

```bash
docker push aperfer126/2048
docker run -d -p 80:80 aperfer126/2048
```

![Push y run del juego 2048](img/image8.png)

---

## 8. Resultado final

El juego 2048 queda accesible desde el navegador en la IP del servidor:

![Juego 2048 en el navegador](img/image9.png)


---

## 🛠️ Tecnologías utilizadas

| Tecnología | Descripción |
|---|---|
| **Docker** | Motor de contenedores para construir y ejecutar la imagen |
| **Nginx** | Servidor web que sirve el juego estático |
| **Git** | Clonación del código fuente del juego durante el build |
| **Docker Hub** | Registro público donde se publica la imagen `aperfer126/2048` |
| **Ubuntu** | Sistema operativo del servidor anfitrión |