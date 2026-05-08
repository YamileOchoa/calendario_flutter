# 📅 Calendario Flutter

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

_Aplicación de calendario móvil moderna con diseño dark mode, desarrollada en Flutter._

</div>

---

## ✨ Características

- 🌑 **Dark mode** — diseño oscuro minimalista inspirado en apps nativas iOS/Android
- 📆 **Vista mensual** — grid de días con navegación entre meses
- 🔵 **Indicadores de eventos** — puntos de color bajo los días con actividades
- 📋 **Lista de eventos diarios** — sección "Hoy" con todos los eventos del día seleccionado
- ✅ **Tareas completadas** — eventos tachados con estilo diferenciado
- 🌍 **Interfaz en español** — días, meses y etiquetas completamente en español
- ⚡ **Animaciones suaves** — transiciones animadas al seleccionar días

---

## 📸 Pantallas

|          Vista Mensual           |          Detalle del Día          |
| :------------------------------: | :-------------------------------: |
| Grid oscuro con eventos marcados | Lista de eventos con hora y color |

---

## 🗂️ Eventos incluidos

Semana del **22 al 28 de Septiembre 2023**:

| Día    | Eventos                                                                                  |
| ------ | ---------------------------------------------------------------------------------------- |
| Lun 22 | WIC - Reunión de Estatus · Revisión de Arquitectura ERP · Daily Proyecto Smart           |
| Mar 23 | Reunión de Coordinación · Daily Proyecto Smart · Revisión 00360 · AAA Weekly Portfolio   |
| Mié 24 | Daily Proyecto Smart · Temas del día · ClayEvaluación Alimentaria · AAA Daily Avances    |
| Jue 25 | Daily Proyecto Smart · ClayEvaluación Alimentaria · AAA Daily Avances · WIC Daily WICR98 |
| Vie 26 | Daily Proyecto Smart · Reunión Interna de Gerencia · ClayEvaluación · WIC Daily WICR98   |
| Sáb 27 | Daily Proyecto Smart · LAN VECGI HTORXICO · Aplicaciones Móviles Multiplataforma         |
| Dom 28 | Daily Proyecto Smart · Revisión 00360 Micro                                              |

---

## 🚀 Cómo correrlo

### Requisitos previos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) instalado
- [Visual Studio Code](https://code.visualstudio.com/) con extensión Flutter
- Git instalado

### Pasos

```bash
# 1. Clonar el repositorio
git clone https://github.com/YamileOchoa/calendario_flutter.git

# 2. Entrar a la carpeta
cd calendario_flutter

# 3. Instalar dependencias
flutter pub get

# 4. Correr la app
flutter run
```

> Selecciona **Chrome** como dispositivo para verlo en web, o conecta un emulador Android/iOS.

---

## 🏗️ Estructura del proyecto

```
calendario_flutter/
├── lib/
│   └── main.dart        # Toda la lógica y UI de la app
├── pubspec.yaml         # Dependencias del proyecto
├── .gitignore           # Archivos ignorados por Git
└── README.md            # Este archivo
```

---

## 🎨 Paleta de colores

| Color         | Hex       | Uso                                 |
| ------------- | --------- | ----------------------------------- |
| 🖤 Background | `#111318` | Fondo principal                     |
| ⬛ Surface    | `#1C1F27` | Cards y superficies                 |
| ⬜ White      | `#EEEEEE` | Texto principal y día seleccionado  |
| 🩶 Muted      | `#6B7280` | Texto secundario y días sin eventos |
| 🔵 Blue       | `#60A5FA` | Eventos tipo reunión                |
| 🟢 Green      | `#34D399` | Eventos tipo daily / seguimiento    |
| 🔴 Red        | `#EF4444` | Eventos importantes                 |

---

## 🛠️ Tecnologías

- **Flutter** — framework multiplataforma
- **Dart** — lenguaje de programación
- **Material 3** — sistema de diseño de Google
- **VSCode** — editor de código

---

## 👨‍💻 Desarrollo

Proyecto desarrollado con fines académicos como ejercicio de diseño UI/UX en Flutter, implementando una interfaz de calendario moderna con diseño dark mode y datos reales de una semana laboral.

---

<div align="center">
  Hecho con ❤️ en Flutter
</div>
