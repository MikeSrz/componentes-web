# Guía de Inicio Rápido: Proyecto Web (Vue + PHP)

Este proyecto utiliza Docker para ejecutar dos entornos simultáneos:
1. **Frontend (Vue.js)**: Para la interfaz de usuario moderna.
2. **Backend (PHP)**: Para lógica de servidor y scripts.

## 🚀 Cómo Arrancar

1. **Abre tu terminal** en la carpeta principal del proyecto (`web_component`).
2. **Ejecuta el comando** para construir y levantar los contenedores:
   ```bash
   docker-compose up --build
   ```
3. Espera a que termine. Verás mensajes de log de colores indicando que `dashboard` y `phpdebugger` han iniciado.

## 🌐 Dónde ver tu proyecto

Una vez arrancado, tienes dos puertas de entrada:

### 1. El Frontend (Vue.js)
*   **URL**: [http://localhost:5173](http://localhost:5173)
*   **Qué es**: Tu aplicación web visual.
*   **Archivos a editar**: Todo lo que está en `src/Dashboard/`.
    *   *Ejemplo*: Edita `src/Dashboard/src/App.vue` y verás los cambios al instante.

### 2. El Backend/Debugger (PHP)
*   **URL**: [http://localhost:9999](http://localhost:9999)
*   **Qué es**: Tu servidor de archivos y PHP clásico.
*   **Archivos a editar**: Cualquier archivo PHP en la carpeta `src/`.
    *   *Ejemplo*: Crea un archivo `test.php` en la carpeta `src` y visítalo en `http://localhost:9999/test.php`.

## 🛠️ Flujo de Trabajo Típico

1. **Diseño**: Trabajas en `localhost:5173` editando los componentes Vue.
2. **Lógica**: Si necesitas un script PHP, lo creas en `src/` y lo pruebas en `localhost:9999`.
3. **Conexión**: Más adelante, tu Vue (5173) podrá pedir datos a tu PHP (9999) usando `fetch` o `axios`.

## 🛑 Cómo Detener

En la terminal donde corre Docker, presiona `Ctrl + C` para detener los servidores de forma segura.
