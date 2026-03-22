# ☕ Triad Coffee Roasters — Inventory Management Integrated with POS

A web-based **Inventory Management System** tightly integrated with a **Point of Sale (POS)** module, built specifically for Triad Coffee Roasters. This system streamlines day-to-day operations by tracking stock levels in real time, syncing inventory changes with every sale, and giving staff a unified platform for both selling and managing goods.

---

## 📋 Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
- [Project Structure](#project-structure)
- [Usage](#usage)
- [Screenshots](#screenshots)
- [Contributing](#contributing)
- [License](#license)

---

## ✨ Features

- **Point of Sale (POS)** — Process customer orders and transactions quickly through a clean, intuitive interface
- **Inventory Management** — Add, update, and remove products; track stock levels across all coffee items and supplies
- **Real-Time Stock Sync** — Inventory is automatically updated whenever a sale is completed through the POS
- **Low Stock Alerts** — Get notified when items fall below set thresholds to prevent stockouts
- **Sales Reporting** — View transaction history and sales summaries to make informed purchasing decisions
- **Product Catalog** — Manage coffee products, roast varieties, merchandise, and other items in one place
- **User-Friendly Dashboard** — A centralized view of key metrics for both cashiers and managers

---

## 🛠 Tech Stack

| Layer      | Technology           |
|------------|----------------------|
| Frontend   | HTML, CSS, JavaScript |
| Backend    | PHP                  |
| Database   | MySQL (recommended)  |

---

## 🚀 Getting Started

### Prerequisites

Make sure you have the following installed on your machine:

- **PHP** >= 7.4
- **MySQL** >= 5.7 (or MariaDB)
- A local server environment such as:
  - [XAMPP](https://www.apachefriends.org/) *(recommended)*
  - [WAMP](https://www.wampserver.com/)
  - [Laragon](https://laragon.org/)
- A modern web browser (Chrome, Firefox, Edge)

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/Jyrrel/Triad_Coffee_Roasters_Inventory_Management_Integrated_with_POS.git
   ```

2. **Move the project folder to your server's root directory**

   For XAMPP, copy the folder to:
   ```
   C:/xampp/htdocs/
   ```

3. **Create the database**

   - Open **phpMyAdmin** (usually at `http://localhost/phpmyadmin`)
   - Create a new database (e.g., `triad_coffee_db`)
   - Import the provided `.sql` file found in the project folder

4. **Configure the database connection**

   Open the database configuration file (e.g., `config.php` or `connection.php`) and update the credentials:

   ```php
   define('DB_HOST', 'localhost');
   define('DB_USER', 'root');       // your MySQL username
   define('DB_PASS', '');           // your MySQL password
   define('DB_NAME', 'triad_coffee_db');
   ```

5. **Run the application**

   Open your browser and go to:
   ```
   http://localhost/Triad_Coffee_Roasters_Inventory_Management/
   ```

---

## 📁 Project Structure

```
Triad_Coffee_Roasters_Inventory_Management_Integrated_with_POS/
└── Triad_Coffee_Roasters_Inventory_Management/
    ├── assets/             # CSS stylesheets, JS scripts, images
    ├── includes/           # Reusable PHP components (header, footer, DB connection)
    ├── modules/
    │   ├── inventory/      # Inventory management pages and logic
    │   └── pos/            # Point of Sale interface and logic
    ├── config.php          # Database configuration
    └── index.php           # Application entry point
```

> ⚠️ Actual folder names may vary slightly depending on the uploaded source files.

---

## 🖥 Usage

1. **Log in** with your admin or cashier credentials
2. **POS Module** — Select products, process a sale, and print or issue a receipt
3. **Inventory Module** — View current stock, add new items, edit quantities, or remove discontinued products
4. **Dashboard** — Monitor sales activity and inventory status at a glance
5. **Reports** — Review transaction logs and identify top-selling or low-stock items

---

## 🤝 Contributing

Contributions are welcome! To get started:

1. Fork the repository
2. Create a new branch: `git checkout -b feature/your-feature-name`
3. Commit your changes: `git commit -m "Add your feature"`
4. Push to the branch: `git push origin feature/your-feature-name`
5. Open a Pull Request

---

## 📄 License

This project is intended for academic and educational purposes. Please contact the repository owner for usage or distribution rights.

---

> Built with ❤️ for Triad Coffee Roasters
