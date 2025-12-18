# Arquitectura del Sistema

Este diagrama muestra cómo interactúan tu ordenador (Host) y los dos contenedores Docker.

```mermaid
graph TD
    subgraph Host_Windows_WSL [Tu Ordenador (Windows/WSL)]
        Browser[Navegador Web]
        VSCode[VS Code / Editor]
        FileSystem[Archivos en disco (./src)]
    end

    subgraph Docker_Network [Red Virtual de Docker]
        direction LR
        
        subgraph Container_Dashboard [Contenedor: dashboard]
            NodeProcess[Node.js / Vite]
            Port5173((Puerto 5173))
        end

        subgraph Container_PHP [Contenedor: phpdebugger]
            ApachePHP[Apache + PHP + Xdebug]
            Port80((Puerto 80))
        end
    end

    %% Conexiones de Red (Puertos)
    Browser -- "http://localhost:5173" --> Port5173
    Port5173 --> NodeProcess
    
    Browser -- "http://localhost:9999" --> Port80
    Port80 --> ApachePHP

    %% Sincronización de Archivos (Volúmenes)
    FileSystem -.-> |Montaje / src / Sincronizado| NodeProcess
    FileSystem -.-> |Montaje / src / Sincronizado| ApachePHP
    
    %% Xdebug (Depuración)
    ApachePHP -.-> |Conexión Xdebug :9003| VSCode

    %% Notas
    style Host_Windows_WSL fill:#e1f5fe,stroke:#01579b
    style Docker_Network fill:#f3e5f5,stroke:#4a148c
    style Container_Dashboard fill:#e8f5e9,stroke:#2e7d32
    style Container_PHP fill:#fff3e0,stroke:#ef6c00
```

## Explicación de las Flechas

1.  **Navegador -> Puerto 5173**: Cuando entras a tu Dashboard, el navegador habla con el contenedor de Node/Vite.
2.  **Navegador -> Puerto 9999**: Cuando quieres ver un PHP, el navegador habla con el puerto 9999, que Docker redirige al puerto 80 del contenedor PHP.
3.  **Archivos -.-> Contenedores**: Ambas cajas "leen" la misma carpeta de tu disco duro. Si cambias un archivo en VS Code, ambos contenedores lo ven al instante (gracias a los Volúmenes).
4.  **Conexión Xdebug**: Una línea especial punteada. El contenedor PHP puede "llamar a casa" (a tu VS Code) para decir "¡Ey! Me he parado en este punto de ruptura (breakpoint), ¿qué hago?".
