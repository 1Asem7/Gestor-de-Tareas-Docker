#!/bin/bash

# Script de automatización para To-Do List Docker
# Ejecutar: bash docker-setup.sh o chmod +x docker-setup.sh && ./docker-setup.sh

echo -e "\n\033[36m====================================\033[0m"
echo -e "\033[36m  📝 To-Do List Docker Setup\033[0m"
echo -e "\033[36m====================================\033[0m"

# Menú principal
echo -e "\n\033[33mSelecciona una opción:\033[0m"
echo -e "\033[37m1. Construir imagen Docker\033[0m"
echo -e "\033[37m2. Ejecutar contenedor\033[0m"
echo -e "\033[37m3. Construir y ejecutar (Todo)\033[0m"
echo -e "\033[37m4. Ver logs del contenedor\033[0m"
echo -e "\033[37m5. Detener contenedor\033[0m"
echo -e "\033[37m6. Eliminar contenedor\033[0m"
echo -e "\033[37m7. Ejecutar con Docker Compose\033[0m"
echo -e "\033[37m8. Salir\033[0m"

read -p $'\n\033[37mIngresa el número de la opción: \033[0m' opcion

case $opcion in
  1)
    echo -e "\n\033[36m🏗️  Construyendo imagen Docker...\033[0m"
    docker build -t todo-app:1.0 .
    echo -e "\n\033[32m✅ Imagen construida exitosamente\033[0m"
    ;;

  2)
    echo -e "\n\033[36m▶️  Ejecutando contenedor...\033[0m"
    read -p "Nombre del contenedor (default: todo-container): " nombreContenedor
    nombreContenedor=${nombreContenedor:-"todo-container"}
    
    docker run -d -p 3000:3000 --name $nombreContenedor todo-app:1.0
    echo -e "\n\033[32m✅ Contenedor ejecutándose\033[0m"
    echo -e "\033[33m🌐 Accede a: http://localhost:3000\033[0m"
    ;;

  3)
    echo -e "\n\033[36m🏗️  Construyendo imagen...\033[0m"
    docker build -t todo-app:1.0 .
    
    echo -e "\n\033[36m▶️  Ejecutando contenedor...\033[0m"
    docker run -d -p 3000:3000 --name todo-container todo-app:1.0
    
    echo -e "\n\033[32m✅ Aplicación iniciada\033[0m"
    echo -e "\033[33m🌐 Accede a: http://localhost:3000\033[0m"
    echo -e "\n\033[36m📝 Comandos útiles:\033[0m"
    echo -e "\033[37m   Ver logs: docker logs todo-container\033[0m"
    echo -e "\033[37m   Logs en vivo: docker logs -f todo-container\033[0m"
    echo -e "\033[37m   Detener: docker stop todo-container\033[0m"
    ;;

  4)
    echo -e "\n\033[36m📋 Logs del contenedor:\033[0m"
    docker logs -f todo-container
    ;;

  5)
    echo -e "\n\033[33m⛔ Deteniendo contenedor...\033[0m"
    docker stop todo-container
    echo -e "\n\033[32m✅ Contenedor detenido\033[0m"
    ;;

  6)
    echo -e "\n\033[31m🗑️  Eliminando contenedor...\033[0m"
    docker rm todo-container
    echo -e "\n\033[32m✅ Contenedor eliminado\033[0m"
    ;;

  7)
    echo -e "\n\033[36m▶️  Ejecutando con Docker Compose...\033[0m"
    docker-compose up -d
    echo -e "\n\033[32m✅ Aplicación iniciada con Docker Compose\033[0m"
    echo -e "\033[33m🌐 Accede a: http://localhost:3000\033[0m"
    echo -e "\n\033[37m📝 Para detener: docker-compose down\033[0m"
    ;;

  8)
    echo -e "\n\033[33m👋 ¡Hasta luego!\033[0m\n"
    exit 0
    ;;

  *)
    echo -e "\n\033[31m❌ Opción inválida\033[0m"
    ;;
esac

echo -e "\n\033[36m\033[0m"
