# 📚 Servicio Biblioteca Flutter

## 🧩 Descripción General
**Servicio Biblioteca Flutter** es una aplicación móvil multiplataforma desarrollada con **Flutter** que implementa la arquitectura **BLoC (Business Logic Component)** para gestionar el estado de forma eficiente.  
El proyecto está estructurado bajo el patrón **Clean Architecture**, con separación clara entre las capas de datos, lógica y presentación.  
Su objetivo es conectar con un servicio API para mostrar una lista de publicaciones o recursos relacionados, similar al funcionamiento de una biblioteca digital.

---

## 🚀 Tecnologías y Herramientas

- **Flutter** (Framework principal)
- **Dart** (Lenguaje de programación)
- **flutter_bloc** (Gestión del estado reactiva)
- **Clean Architecture** (estructura modular)
- **API REST** (consumo mediante `ApiClient`)
- **Material Design** (interfaz visual nativa)

---

## 🏗️ Estructura del Proyecto

```
lib/
│
├── core/
│   └── api_client.dart          # Cliente para realizar peticiones HTTP
│
├── features/
│   └── posts/
│       ├── data/
│       │   └── posts_repository.dart   # Lógica de acceso a datos
│       ├── logic/
│       │   └── list/posts_list_cubit.dart  # Gestión del estado
│       └── presentation/
│           └── pages/posts_page.dart  # Pantalla principal de publicaciones
│
└── main.dart                    # Punto de entrada principal de la app
```

---

## ⚙️ Instalación y Ejecución

1. **Clona el repositorio**
   ```bash
   git clone https://github.com/Santiprogra/Servicio_Biblioteca_Flutter#
   cd Servicio_Biblioteca_Flutter
   ```

2. **Instala las dependencias**
   ```bash
   flutter pub get
   ```

3. **Ejecuta la aplicación**
   ```bash
   flutter run
   ```

> 💡 Asegúrate de tener configurado correctamente tu entorno Flutter y un emulador o dispositivo físico.

---

## 📱 Funcionalidades Principales

- Visualización dinámica de datos provenientes de una API.
- Arquitectura desacoplada y escalable.
- Manejo del estado mediante **BLoC/Cubit**.
- Diseño adaptable para diferentes orientaciones (vertical y horizontal).
- Compatibilidad con **Android, iOS, Web, Linux, Windows y macOS**.

---

## 🧠 Arquitectura

La aplicación sigue un enfoque **Clean Architecture**, donde:
- La **capa de datos** gestiona la comunicación con el servidor o API.
- La **capa de lógica** controla el flujo de negocio (Cubit/BLoC).
- La **capa de presentación** renderiza la interfaz de usuario.

---

## 🤝 Contribución

1. Realiza un fork del proyecto.  
2. Crea una rama con tu nueva funcionalidad (`git checkout -b feature/nueva-funcionalidad`).  
3. Realiza tus cambios y haz commit (`git commit -m 'Agrega nueva funcionalidad'`).  
4. Sube tus cambios (`git push origin feature/nueva-funcionalidad`).  
5. Crea un Pull Request.

---

## 📄 Licencia

Este proyecto se distribuye bajo la licencia **MIT**.  
Consulta el archivo `LICENSE` para más información.
