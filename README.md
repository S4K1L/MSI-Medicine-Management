---

# 💊 Medicine Management System

A modern and efficient **Medicine Management System** designed to help users organize medications, track dosage schedules, and manage prescriptions with ease.
Built using **Flutter** for the frontend and powered by a **Django REST API backend**, ensuring scalable and secure data management.

The system aims to simplify medication tracking for individuals, caregivers, and healthcare environments.

---

## ✨ Features

* 💊 Add and manage medicines with dosage details
* ⏰ Set medication schedules and reminders
* 📊 Track medication history and adherence
* 🧾 Store prescription information
* 👤 Secure user authentication and profile management
* 🎨 Clean, responsive, and user-friendly Flutter UI
* ⚡ Efficient state management using GetX
* 🌐 Django REST API backend for medicine and user data
* 💾 Local data caching with SharedPreferences
* 🔔 Notification-ready architecture for medication reminders

---

## 📱 Screenshots

|              Login Screen              |              Dashboard Screen             |              Medicine List Screen             |
| :------------------------------------: | :---------------------------------------: | :-------------------------------------------: |
| ![Login](assets/screenshots/login.png) | ![Dashboard](assets/screenshots/home.png) | ![Medicines](assets/screenshots/medicine.png) |

---

## 🛠️ Built With

* **Flutter** — Cross-platform mobile application framework
* **Django REST Framework** — Backend API services
* **GetX** — State Management, Dependency Injection & Routing
* **SharedPreferences** — Local data persistence
* **Dart** — Frontend programming language
* **Python** — Backend programming language

---

## 🧩 Architecture Overview

```plaintext
lib/
├── controllers/      # GetX controllers for medicine logic & state
├── models/           # Data models (User, Medicine, Prescription, Schedule)
├── services/         # API services and local storage handlers
├── views/            # UI screens and widgets
├── utils/            # Helper functions, themes, constants
└── main.dart         # Application entry point
```

> The backend runs as a separate **Django project**, providing REST APIs for authentication, medicine management, scheduling, and medical history.

---

## 🚀 Getting Started

Follow these steps to run the project locally.

### 1. **Clone the repository**

```bash
git clone https://github.com/yourusername/Medicine-Management-System.git
cd Medicine-Management-System
```

---

### 2. **Install Flutter dependencies**

```bash
flutter pub get
```

---

### 3. **Setup Django Backend**

Open or clone the backend project and install dependencies.

```bash
pip install -r requirements.txt
```

Run migrations and start the development server.

```bash
python manage.py migrate
python manage.py runserver
```

Default API endpoint:

```
http://127.0.0.1:8000/api/
```

---

### 4. **Connect Flutter App to Backend**

Update the API base URL inside:

```
services/api_service.dart
```

Example:

```dart
const baseUrl = "http://127.0.0.1:8000/api/";
```

---

### 5. **Run the Application**

```bash
flutter run
```

---

## 🔑 Environment Configuration

For better security and maintainability:

* Store API keys and endpoints in **environment variables**
* Use packages like **flutter_dotenv** for configuration
* Avoid committing sensitive credentials to the repository

---

## 📈 Future Improvements

* 📲 Push notifications for medicine reminders
* 📊 Medication analytics and adherence reports
* 🧾 Prescription scanning using OCR
* 👨‍⚕️ Doctor and caregiver access support
* 🌐 Multi-language support
* 🌙 Dark mode UI

---

## 🤝 Contributing

Contributions are welcome! 🎉

If you would like to improve the project:

```bash
# Create a feature branch
git checkout -b feature/YourFeature

# Commit your changes
git commit -m "Add new feature"

# Push your branch
git push origin feature/YourFeature
```

Then open a **Pull Request**.

---

## 📄 License

This project is licensed under the **MIT License**.

---

## 💬 Connect with Me

* LinkedIn: [https://www.linkedin.com/in/s4k1l](https://www.linkedin.com/in/s4k1l)

---

> **Built with ❤️ using Flutter, Django, and GetX to simplify medicine management.**

---

Just tell me.
