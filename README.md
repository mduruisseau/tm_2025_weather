# TM 2025 Weather App

A Flutter weather application built for the BAC+5 Flutter Tech course.

## Features

- **Authentication**: Simulated login flow with environment-specific credentials.
- **Weather**: Fetches weather data using Open-Meteo API.
- **Air Quality**: Fetches air quality data.
- **Environment Management**: Uses `.env` files and `flutter_dotenv`.
- **Architecture**: Feature-First structure with Cubit for state management and GetIt/Injectable for DI.

## Setup

1.  **Clone the repository**.
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Generate code** (for Injectable/JSON Serialization):
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```
4.  **Configure Environment Variables**:
    - Copy `.env.example` to `.env`.
    - Fill in the required values (API Keys, URLs).
    ```properties
    WEATHER_API_BASE_URL=https://api.open-meteo.com/v1
    WEATHER_API_KEY=your_weather_api_key
    AIR_QUALITY_API_BASE_URL=https://air-quality-api.open-meteo.com/v1
    AIR_QUALITY_API_KEY=your_aq_api_key
    ```

## Running the App

### Development Environment (Default)

- **Command**:
  ```bash
  flutter run
  ```
- **Authentication**:
  - Username: `admin`
  - Password: Any non-empty string (e.g., `123`).
- **Logging**: HTTP requests and responses are logged to the console.

### Production Environment

- **Command**:
  ```bash
  flutter run --dart-define=ENV=prod
  ```
- **Authentication**:
  - Username: `admin`
  - Password: `password` (Strict check).
- **Logging**: HTTP logging is disabled.

## Project Structure

The project follows a **Feature-First** architecture:

- `lib/core`: Shared components, DI, constants.
- `lib/features/auth`: Authentication logic and UI.
- `lib/features/weather`: Weather feature.
- `lib/features/air_quality`: Air Quality feature.
