# 🌤️ Weather App

A modern Flutter weather application built using **Riverpod** for state management and **Dio** for API communication.

Get real-time weather information for multiple cities with a clean and modern user interface.

## ✨ Features

- 🌡️ Display current temperature.
- 💨 Display wind speed.
- 🌍 Select between six cities:
  - Cairo
  - Kafr El Sheikh
  - Amman
  - Riyadh
  - Dubai
  - London
- 🔄 Automatically fetch weather data when changing cities.
- ⏳ Loading state while fetching data.
- ⚠️ Error handling with a retry option.
- 🔃 Refresh weather data.
- ☀️ Dynamic weather icons based on temperature.

## 🛠️ Technologies

- Flutter
- Dart
- Riverpod (`flutter_riverpod`)
- Dio
- Open-Meteo API

## 🌐 Weather API

This project uses the free [Open-Meteo API](https://open-meteo.com/) to retrieve current weather information.

**No API key is required.**

The application retrieves:
- `temperature_2m`
- `wind_speed_10m`

## 📁 Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── weather.dart
│   └── city.dart
├── repo/
│   └── weather_repo.dart
├── providers/
│   └── weather_providers.dart
└── screens/
    └── weather_screen.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code

### Installation

1. Clone the repository:

```bash
git clone YOUR_REPOSITORY_URL
```

2. Navigate to the project directory:

```bash
cd weather_app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## 📸 Screenshots

### Weather Dashboard
<!-- Add your application screenshot here -->

### Loading State
<!-- Add your loading screenshot here -->

### City Selection
<!-- Add your city selection screenshot here -->

## 🧠 State Management

This application uses Riverpod to manage application state and dependencies.

- `dioProvider`: Provides the Dio HTTP client.
- `weatherRepoProvider`: Provides the weather repository.
- `selectedCityProvider`: Manages the selected city.
- `weatherProvider`: Fetches weather data using `FutureProvider`.

Whenever the selected city changes, Riverpod automatically triggers a new weather request.

## 👨‍💻 Author

**Emad Anwer**

---

*Built as part of the Software Development for Mobile Applications course.*
