# Guía Rápida de Despliegue

Sigue estos pasos para arrancar el proyecto desde cero.

## 1. Requisitos Previos
- Tener **Docker Desktop** instalado y abierto.

## 2. Iniciar la Aplicación
Abre una terminal en la carpeta raíz del proyecto y ejecuta:

```bash
docker compose up -d --build
```
*Esto descargará las imágenes y levantará los contenedores.*

## 3. Configuración Inicial (Solo la primera vez)
Una vez que los contenedores estén corriendo, necesitas crear las tablas en la base de datos:

```bash
docker compose exec backend php artisan migrate
```
*Si te pregunta confirma escribiendo `yes`.*

## 4. Acceder al Proyecto

| Servicio | URL | Descripción |
|----------|-----|-------------|
| **Frontend (Vue)** | http://localhost:5173 | La página web principal (Dashboard) |
| **Backend (Laravel)** | http://localhost:9999 | La API (ej: `/get/clientes`) |

## Comandos Útiles para solucionar problemas

Si haces cambios y no se ven, o tienes problemas de caché/configuración:

```bash
# Limpiar caché de Laravel
docker compose exec backend php artisan optimize:clear

# Actualizar el autoloader de PHP (si no encuentra clases)
docker compose exec backend composer dump-autoload
```

## Detener todo
```bash
docker compose down
```

## Comandos de Docker Útiles:
```bash
#Para ejecutar un comando dentro de un servicio en Docker Compose:
$docker compose exec <servicio> <comando>
```

