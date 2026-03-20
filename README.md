# 🏪 My Perfect POS (Point of Sale)

A highly adaptable, multi-industry Point of Sale system built with **Flutter**.

This project uses a **Configuration-Driven Architecture**, allowing a single codebase to instantly transform into a Retail split-screen register or a Restaurant table-management system simply by changing one line of code in a master configuration file.

## 🚀 The Vision
Inspired by industry leaders like Square POS and Toast POS, this software is designed to be:
* **Universal:** Adaptable for Retail, Cafes, Fast Food, and Full-Service Restaurants.
* **Global:** Built-in, real-time multi-language support (English, French, Arabic) with native Right-to-Left (RTL) layout flipping.
* **Scalable:** Modular folder structure built for easy debugging and future expansion.

---

## 🏗️ System Architecture

### 1. Configuration-Driven Engine
The heart of the app is `lib/core/config/config.dart`. By changing `AppConfig.currentSystem`, the entire UI routing changes.
* `BusinessType.retail` bypasses tables and loads the direct POS Register.
* `BusinessType.restaurant` loads the Table Floor Plan, enabling multi-session ticket management.

### 2. State Management (The "Brains")
The app uses the **Provider** package to manage state across the application:
* `CartProvider`: Acts as a multi-session filing cabinet. It manages multiple shopping carts simultaneously (e.g., "Table 1" and "Table 4" have independent, preserved states).
* `OrderProvider`: The database memory. It saves completed transactions so they can be viewed in the Order History.
* `LanguageProvider`: Listens for live language changes and instantly redraws the entire UI with the correct dictionary.

---

## 📂 Folder Structure
We enforce strict modularity to prevent "spaghetti code."

```text
lib/
├── core/                    # Universal tools
│   ├── config/              # Master config.dart
│   └── localization/        # en.dart, fr.dart, ar.dart & app_translations.dart
│
├── data/                    # Blueprints
│   └── models/              # product.dart, cart_item.dart, order.dart, restaurant_table.dart
│
├── features/                # Visual Modules
│   ├── cart/                # Cart UI and CartProvider
│   ├── catalog/             # Product Grid and Category Filtering
│   ├── checkout/            # Payment processing pop-up
│   ├── history/             # Order History UI and OrderProvider
│   ├── register/            # The combined POS Register layout
│   └── restaurant_layout/   # The interactive Table Floor Plan
│
└── main.dart                # App initialization and routing