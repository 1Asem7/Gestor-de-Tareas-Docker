# Script de automatización para To-Do List Docker
# Ejecutar: .\docker-setup.ps1

Write-Host "`n====================================" -ForegroundColor Cyan
Write-Host "  📝 To-Do List Docker Setup" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Menú principal
Write-Host "`nSelecciona una opción:" -ForegroundColor Yellow
Write-Host "1. Construir imagen Docker" -ForegroundColor White
Write-Host "2. Ejecutar contenedor" -ForegroundColor White
Write-Host "3. Construir y ejecutar (Todo)" -ForegroundColor Green
Write-Host "4. Ver logs del contenedor" -ForegroundColor White
Write-Host "5. Detener contenedor" -ForegroundColor Red
Write-Host "6. Eliminar contenedor" -ForegroundColor Red
Write-Host "7. Ejecutar con Docker Compose" -ForegroundColor Cyan
Write-Host "8. Salir" -ForegroundColor White

$opcion = Read-Host "`nIngresa el número de la opción"

switch ($opcion) {
  "1" {
    Write-Host "`n🏗️  Construyendo imagen Docker..." -ForegroundColor Cyan
    docker build -t todo-app:1.0 .
    Write-Host "`n✅ Imagen construida exitosamente" -ForegroundColor Green
  }

  "2" {
    Write-Host "`n▶️  Ejecutando contenedor..." -ForegroundColor Cyan
    $nombreContenedor = Read-Host "Nombre del contenedor (default: todo-container)"
    if ($nombreContenedor -eq "") { $nombreContenedor = "todo-container" }
    
    docker run -d -p 3000:3000 --name $nombreContenedor todo-app:1.0
    Write-Host "`n✅ Contenedor ejecutándose" -ForegroundColor Green
    Write-Host "🌐 Accede a: http://localhost:3000" -ForegroundColor Yellow
  }

  "3" {
    Write-Host "`n🏗️  Construyendo imagen..." -ForegroundColor Cyan
    docker build -t todo-app:1.0 .
    
    Write-Host "`n▶️  Ejecutando contenedor..." -ForegroundColor Cyan
    docker run -d -p 3000:3000 --name todo-container todo-app:1.0
    
    Write-Host "`n✅ Aplicación iniciada" -ForegroundColor Green
    Write-Host "🌐 Accede a: http://localhost:3000" -ForegroundColor Yellow
    Write-Host "`n📝 Comandos útiles:" -ForegroundColor Cyan
    Write-Host "   Ver logs: docker logs todo-container" -ForegroundColor Gray
    Write-Host "   Logs en vivo: docker logs -f todo-container" -ForegroundColor Gray
    Write-Host "   Detener: docker stop todo-container" -ForegroundColor Gray
  }

  "4" {
    Write-Host "`n📋 Logs del contenedor:" -ForegroundColor Cyan
    docker logs -f todo-container
  }

  "5" {
    Write-Host "`n⛔ Deteniendo contenedor..." -ForegroundColor Yellow
    docker stop todo-container
    Write-Host "`n✅ Contenedor detenido" -ForegroundColor Green
  }

  "6" {
    Write-Host "`n🗑️  Eliminando contenedor..." -ForegroundColor Red
    docker rm todo-container
    Write-Host "`n✅ Contenedor eliminado" -ForegroundColor Green
  }

  "7" {
    Write-Host "`n▶️  Ejecutando con Docker Compose..." -ForegroundColor Cyan
    docker-compose up -d
    Write-Host "`n✅ Aplicación iniciada con Docker Compose" -ForegroundColor Green
    Write-Host "🌐 Accede a: http://localhost:3000" -ForegroundColor Yellow
    Write-Host "`n📝 Para detener: docker-compose down" -ForegroundColor Gray
  }

  "8" {
    Write-Host "`n👋 ¡Hasta luego!" -ForegroundColor Yellow
    exit
  }

  default {
    Write-Host "`n❌ Opción inválida" -ForegroundColor Red
  }
}

Write-Host "`n" -ForegroundColor Cyan
