# Yes/No App

## Descripción

Esta es una aplicación de chat simple desarrollada en Flutter que permite a los usuarios enviar mensajes. Si un mensaje termina con un signo de interrogación (`?`), la aplicación simula una respuesta automática de "ella" utilizando la API [yes-no-wtf](https://yes-no-wtf.vercel.app/api), que devuelve una respuesta de "sí" o "no" junto con una imagen o GIF.

## Características

- **Interfaz de chat en tiempo real**: La aplicación ofrece una interfaz de chat fluida donde los mensajes se muestran al instante.
- **Respuestas automáticas**: Al enviar un mensaje que termina en `?`, se obtiene una respuesta automática con una imagen.
- **Gestión de estado con Provider**: El estado de la aplicación se gestiona de manera eficiente utilizando el paquete `provider`.
- **Arquitectura limpia**: El código está organizado en capas (config, domain, infrastructure, presentation) para facilitar su mantenimiento y escalabilidad.

## Estructura del Proyecto

El proyecto sigue una arquitectura limpia y está organizado de la siguiente manera:

- **`lib/`**: Contiene todo el código fuente de la aplicación.
  - **`config/`**: Configuraciones de la aplicación, como temas y helpers.
  - **`domain/`**: Entidades y lógica de negocio principal.
  - **`infrastructure/`**: Implementaciones de repositorios y modelos de datos.
  - **`presentation/`**: UI de la aplicación, incluyendo pantallas, widgets y proveedores de estado.

## Cómo empezar

### Prerrequisitos

- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- Un editor de código como [VS Code](https://code.visualstudio.com/) o [Android Studio](https://developer.android.com/studio).

### Instalación

1. **Clona el repositorio:**

   ```bash
   git clone https://github.com/tu-usuario/yes-no-app.git
   ```

2. **Navega al directorio del proyecto:**

   ```bash
   cd yes-no-app
   ```

3. **Instala las dependencias:**

   ```bash
   flutter pub get
   ```

4. **Ejecuta la aplicación:**

   ```bash
   flutter run
   ```

## Dependencias

- `flutter/material`: Para los componentes de la interfaz de usuario.
- `provider`: Para la gestión del estado.
- `dio`: Para realizar peticiones HTTP a la API.

¡Gracias por revisar el proyecto!
