# 📝 Gestor de Tareas - To-Do List con Docker

Una aplicación web minimalista para gestionar tareas (To-Do List) desarrollada con **Node.js + Express** en el backend, **HTML5 + CSS3 + Vanilla JavaScript** en el frontend, y ejecutada mediante **Docker**.

## ✨ Características

- ✅ Agregar, completar y eliminar tareas
- 🎨 Interfaz minimalista en Dark Mode (estilo editor de código)
- 💾 Almacenamiento persistente en archivo JSON
- 📱 Diseño responsivo con Flexbox
- 🐳 Completamente containerizado con Docker
- ⚡ Imagen Docker optimizada con multi-stage build
- 🏥 Health Check integrado

## 📋 Estructura del Proyecto

```
ProyectoDocker/
├── package.json           # Dependencias del proyecto
├── server.js              # Servidor Express (Backend)
├── Dockerfile             # Configuración de Docker
├── .dockerignore           # Archivos ignorados en Docker
├── .gitignore             # Archivos ignorados en Git
├── README.md              # Este archivo
└── public/
    └── index.html         # Frontend (HTML + CSS + JS)
```

## 🛠️ Requisitos Previos

- **Docker** instalado en tu sistema ([descargar](https://www.docker.com/products/docker-desktop))
- **Git** (opcional, para clonar el repositorio)
- Terminal o Command Prompt

## 🚀 Instalación y Ejecución

### Opción 1: Usando Docker (Recomendado)

#### 1. Construir la imagen Docker

```bash
docker build -t todo-app:1.0 .
```

**Explicación:**

- `docker build`: Construye una imagen Docker
- `-t todo-app:1.0`: Etiqueta (nombre) de la imagen
- `.`: Usa el Dockerfile del directorio actual

#### 2. Ejecutar el contenedor

```bash
docker run -d -p 3000:3000 --name todo-container todo-app:1.0
```

**Explicación:**

- `docker run`: Crea y ejecuta un contenedor
- `-d`: Modo desacoplado (background)
- `-p 3000:3000`: Mapea puerto 3000 del contenedor al puerto 3000 de tu máquina
- `--name todo-container`: Nombre del contenedor
- `todo-app:1.0`: Imagen a usar

#### 3. Acceder a la aplicación

Abre tu navegador web y ve a:

```
http://localhost:3000
```

### Opción 2: Ejecutar Localmente (Sin Docker)

Si prefieres ejecutar la aplicación sin Docker:

#### 1. Instalar dependencias

```bash
npm install
```

#### 2. Ejecutar el servidor

```bash
npm start
```

#### 3. Acceder a la aplicación

```
http://localhost:3000
```

## 📝 Comandos Docker Útiles

### Ver contenedores ejecutándose

```bash
docker ps
```

### Ver todos los contenedores (incluyendo los detenidos)

```bash
docker ps -a
```

### Ver logs del contenedor

```bash
docker logs todo-container
```

### Seguir logs en tiempo real

```bash
docker logs -f todo-container
```

### Detener el contenedor

```bash
docker stop todo-container
```

### Iniciar el contenedor nuevamente

```bash
docker start todo-container
```

### Eliminar el contenedor

```bash
docker rm todo-container
```

### Eliminar la imagen

```bash
docker rmi todo-app:1.0
```

### Ejecutar el contenedor con volumen (para persistencia)

```bash
docker run -d -p 3000:3000 -v $(pwd):/app --name todo-container todo-app:1.0
```

**Nota para Windows PowerShell:**

```bash
docker run -d -p 3000:3000 -v ${PWD}:/app --name todo-container todo-app:1.0
```

## 🎨 Características del Diseño

### Dark Mode Minimalista

- Colores oscuros base: `#1a1a2e`, `#0f3460`
- Texto claro: `#e0e0e0`
- Acentos neón: `#00d4ff` (cian), `#ff006e` (magenta)

### Componentes UI

- **Campo de entrada:** Focus con efecto de brillo
- **Botón Agregar:** Gradiente cian con efecto hover
- **Tareas:** Lista con animaciones de entrada y hover
- **Botón Eliminar:** Gradiente magenta con efecto interactivo
- **Estadísticas:** Resumen de total, completadas y pendientes

### Responsividad

- Flexbox para layout flexible
- Media query para dispositivos móviles
- Ancho máximo de 500px para mejor legibilidad

## 🔌 API REST

### Obtener todas las tareas

```http
GET /api/tasks
```

**Respuesta:**

```json
[
  {
    "id": 1716475200000,
    "title": "Mi tarea",
    "completed": false,
    "createdAt": "2026-05-25T10:30:00.000Z"
  }
]
```

### Crear una nueva tarea

```http
POST /api/tasks
Content-Type: application/json

{
  "title": "Nueva tarea"
}
```

**Respuesta:**

```json
{
  "id": 1716475200000,
  "title": "Nueva tarea",
  "completed": false,
  "createdAt": "2026-05-25T10:30:00.000Z"
}
```

### Actualizar tarea (marcar completada)

```http
PUT /api/tasks/1716475200000
Content-Type: application/json

{
  "completed": true
}
```

### Eliminar tarea

```http
DELETE /api/tasks/1716475200000
```

## 📊 Almacenamiento de Datos

Las tareas se almacenan en el archivo `tasks.json` ubicado en la raíz del proyecto:

```json
[
  {
    "id": 1716475200000,
    "title": "Tarea 1",
    "completed": false,
    "createdAt": "2026-05-25T10:30:00.000Z"
  },
  {
    "id": 1716475300000,
    "title": "Tarea 2",
    "completed": true,
    "createdAt": "2026-05-25T10:35:00.000Z"
  }
]
```

## 🐛 Troubleshooting

### El contenedor no inicia

```bash
docker logs todo-container
```

Revisa los logs para ver el error.

### Puerto 3000 ya está en uso

```bash
docker run -d -p 3001:3000 --name todo-container todo-app:1.0
```

Usa un puerto diferente (ej: 3001).

### Eliminar contenedor conflictivo

```bash
docker rm -f todo-container
```

### Limpiar todo (imágenes y contenedores)

```bash
docker system prune -a
```

## 🏗️ Estructura de Carpetas en el Contenedor

Dentro del contenedor Docker, la estructura es:

```
/app/
├── node_modules/
├── package.json
├── server.js
├── tasks.json (se crea automáticamente)
├── public/
│   └── index.html
└── data/ (para futuras expansiones)
```

## 💡 Sugerencias para Mejoras Futuras

- [ ] Agregar autenticación de usuarios
- [ ] Implementar categorías o etiquetas
- [ ] Agregar fechas de vencimiento
- [ ] Base de datos (MongoDB, PostgreSQL)
- [ ] Sistema de notificaciones
- [ ] Modo claro (Light Mode)
- [ ] Exportar tareas a PDF/Excel

## 📜 Licencia

Este proyecto está bajo la licencia MIT - libre para usar, modificar y distribuir.

## 👤 Autor

Desarrollado como proyecto educativo de Programación Distribuida.

---

**¡Disfruta gestionando tus tareas! 🚀**
