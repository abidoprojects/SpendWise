# SpendWise - Advanced Expense Tracker & Analytics

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-success?style=for-the-badge)

SpendWise is a comprehensive personal finance management application built with **Flutter**. It goes beyond simple logging by providing real-time data visualization, smart search capabilities, and persistent storage, helping users understand their spending habits at a glance.

---

## Advanced Features

* **Data Visualization:** Real-time **Pie Charts** powered by `fl_chart` to visualize spending distribution across categories.
* **Persistent Storage:** Integrated with `shared_preferences` to ensure your data stays on your device even after closing the app.
* **Smart Search:** Instantly filter your transactions using the dynamic search bar.
* **Categorization & Icons:** 9+ distinct categories (Housing, Bills, Food, Transport, etc.) with intuitive icons.
* **Date Management:** Built-in Calendar (Date Picker) for precise financial tracking.
* **Localization:** Fully optimized for the Turkish market with **₺ (Turkish Lira)** formatting.
* **Device Preview:** Integrated mockup system to test UI across various screen sizes (iPhone, Android, Tablets).

---

## Technical Stack

| Layer | Technology / Package | Purpose |
| :--- | :--- | :--- |
| **Framework** | Flutter 3.41+ | Cross-platform UI Development |
| **Analytics** | `fl_chart` | Dynamic Pie Chart Visualization |
| **Storage** | `shared_preferences` | Local Data Persistence (JSON-based) |
| **Localization** | `intl` | Date & Currency Formatting |
| **Testing** | `device_preview` | Multi-device UI Synchronization |


## Installation & Setup

1.  **Clone the Repository:**
    ```bash
    git clone [https://github.com/your-username/SpendWise.git](https://github.com/your-username/SpendWise.git)
    ```
2.  **Get Dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the Application:**
    ```bash
    flutter run
    ```

---

## Engineering Highlights (Academic Note)

This project demonstrates the following advanced software engineering concepts:

1. **State Persistence:** Implemented asynchronous data handling to serialize/deserialize JSON objects for local storage.
2. **Dynamic UI Rendering:** Real-time list filtering using a "Search Query" logic that updates the UI instantly.
3. **Data Mapping:** Using `enums` and `Maps` to link business logic (Categories) with UI elements (Icons/Colors).
4. **Responsive Design:** Optimized layout for both Web and Mobile viewports using `MediaQuery` and `LayoutBuilder` principles.
