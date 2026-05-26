# 🚀 Inicio Rápido - To-Do List Docker

## Windows PowerShell

### 1️⃣ Construir la imagen

```powershell
docker build -t todo-app:1.0 .
```

### 2️⃣ Ejecutar el contenedor

```powershell
docker run -d -p 3000:3000 --name todo-container todo-app:1.0
```

### 3️⃣ Abrir en el navegador

```
http://localhost:3000
```

---

## Alternativa con Docker Compose (Más fácil)

### 1️⃣ Ejecutar

```powershell
docker-compose up -d
```

### 2️⃣ Abrir en el navegador

```
http://localhost:3000
```

### 3️⃣ Detener

```powershell
docker-compose down
```

---

## Comandos Útiles

| Comando                         | Descripción              |
| ------------------------------- | ------------------------ |
| `docker ps`                     | Ver contenedores activos |
| `docker logs todo-container`    | Ver logs                 |
| `docker logs -f todo-container` | Ver logs en tiempo real  |
| `docker stop todo-container`    | Detener contenedor       |
| `docker start todo-container`   | Iniciar contenedor       |
| `docker rm todo-container`      | Eliminar contenedor      |
| `docker rmi todo-app:1.0`       | Eliminar imagen          |

---

## Verificar que está funcionando

```powershell
curl http://localhost:3000
```

O simplemente abre tu navegador en `http://localhost:3000` 🎉
