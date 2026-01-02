# Proyecto de Automatización con Node-RED y Home Assistant

Este proyecto despliega un stack de domótica utilizando **Node-RED** y **Home Assistant** con Docker, diseñado para automatizar dispositivos (ej. bombilla WiFi) y controlarlos mediante Telegram.

## 🚀 Despliegue Rápido

Para iniciar todos los servicios, ejecuta en la raíz del proyecto:

```powershell
docker-compose up -d --build
```

Esto levantará:
- **Home Assistant**: [http://localhost:8123](http://localhost:8123)
- **Node-RED**: [http://localhost:1880](http://localhost:1880)

---

## ⚙️ Configuración

### 1. Telegram Bot

Para que Node-RED pueda comunicarse contigo por Telegram:

1.  Abre Telegram y busca al usuario **@BotFather**.
2.  Envía el comando `/newbot`.
3.  Sigue las instrucciones para darle un nombre y un usuario a tu bot.
4.  Al finalizar, BotFather te dará un **HTTP API Token** (ej. `123456789:ABCDefGHIjkLmnOPQRstuVWxyz`). **Guárdalo**.
5.  Ya puedes cerrar la sesión de BotFather y entrar al bot que acabas de crear t.me/NombreBot.

<p align="center">
  <img src="media/TelegramChat.jpeg" width="400">
  <br>
  <i>Conversación con el Bot</i>
</p>

### 2. Home Assistant

1.  Accede a [http://localhost:8123](http://localhost:8123) y crea tu cuenta de administrador.
2.  Tus componentes personalizados (en `custom_components`) ya están cargados automáticamente (en este caso incluimos Xiaomi Miot).
3.  Añade los dispositivos que quieras controlar en Home Assistant desde la sección de **Dispositivos**.
4.  Este dispositivo se guardará como una entidad con un ID único que se usará en Node-RED para controlarlo.
5.  **IMPORTANTE: Crear Token para Node-RED**:
    - Haz clic en tu **Perfil** (círculo con tus iniciales abajo a la izquierda).
    - Desplázate hasta el final de la página a la sección **Tokens de acceso de larga duración**.
    - Haz clic en **CREAR TOKEN**.
    - Escribe "NodeRED" como nombre y pulsa Aceptar.
    - **Copia el token que aparece**. (¡Ojo! Solo se muestra una vez. Si lo pierdes, tendrás que crear uno nuevo).

<p align="center">
  <img src="media/TokensLargaDuracion.jpg" width="600">
  <br>
  <i>Generación del Token en Home Assistant</i>
</p>

### 3. Node-RED Flow

1.  Accede a [http://localhost:1880](http://localhost:1880).
2.  Si es la primera vez, verás un lienzo vacío o el flujo por defecto.
3.  Para importar tu automatización:
    - Menú (tres rayas arriba dcha) -> **Importar**.
    - Selecciona el archivo `flow-node-red.json` de este proyecto (o copia y pega su contenido).
4.  **Configurar Credenciales**:
    - **Telegram**: Doble clic en el nodo de Telegram Receiver/Sender. Haz clic en el lápiz junto a "Bot" y pega tu **API Token** y nombre del bot.
    - **Home Assistant**: Doble clic en cualquier nodo de Home Assistant (azul). Haz clic en el lápiz junto a "Server".
        - Base URL: `http://homeassistant:8123` (Nótese que usamos el nombre del contenedor `homeassistant`, no `localhost`).
        - Access Token: Pega el token que generaste en el paso 2.
        - Entity ID: Pega el ID del dispositivo que añadiste en Home Assistant.
        - Configura la acción que deseas realizar (encender/apagar).
5.  Haz clic en **Deploy** o Instanciar (arriba derecha).

<p align="center">
  <img src="media/ServerNode.jpg" width="600">
  <br>
  <i>Configuración del Servidor Home Assistant</i>
</p>

### Resultado Final
Así debería verse la interacción:

<p align="center">
  <img src="media/FlowNodeRed.png" width="800">
  <br>
  <i>Flujo de Automatización en Node-RED</i>
</p>


Este proyecto es modular, puedes añadir más dispositivos y automatizaciones siguiendo los mismos pasos y también puedes personalizar el flujo de automatización con nuevos componentes o librerías de Node-RED.


### 🎥 Demostración

<p align="center">
  <a href="https://youtu.be/I32XmDytglw" target="_blank">
     <img src="https://img.youtube.com/vi/I32XmDytglw/0.jpg" width="600" alt="Ver Video Demostracion">
  </a>
  <br>
  <i>Haz clic en la imagen para ver el vídeo demostración en YouTube</i>
</p>


---

## 📂 Estructura del Proyecto

- `docker-compose.yml`: Orquestación de contenedores.
- `Dockerfile`: Imagen personalizada de Node-RED con módulos extra.
- `flows.json` / `flow-node-red.json`: Flujos de automatización.
- `custom_components/`: Integraciones extra para Home Assistant (ej. Xiaomi).
