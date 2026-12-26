# Crave-Cart 🍔🛒

**Crave-Cart** is a full-stack, dynamic food ordering and management web application built using Java Servlets, JSP, MySQL, and Bootstrap. It features a robust Model-View-Controller (MVC) architecture, custom DAO patterns, secure user authentication, and an intuitive admin panel for managing food items and order fulfillment.

---

## 🚀 Features

### 👤 User / Customer Side
* **User Authentication:** Secure registration and login system with session management.
* **Food Menu Browsing:** Filter items by category, search functionality, and view dietary details (Veg/Non-Veg badges).
* **Cart & Ordering System:** Add items to cart, manage quantities, and place real-time food orders.
* **Order Tracking:** Track the status of active and past orders seamlessly.

### 🛠️ Admin Panel
* **Dashboard Management:** Overview of store activities and metrics.
* **Food Item Management:** Add new food items, edit existing listings, toggle availability status in real-time, and delete items.
* **Order Management:** View incoming customer orders and manage their fulfillment states.

---

## 🧰 Tech Stack & Tools

* **Backend:** Java Servlets, JavaServer Pages (JSP), JavaBeans / POJO
* **Database & Connectivity:** MySQL, MySQL Connector/J (JDBC)
* **Server Container:** Apache Tomcat 9
* **Frontend:** HTML5, CSS3, Bootstrap, JavaScript, FontAwesome
* **Architecture Design:** MVC (Model-View-Controller) pattern, DAO (Data Access Object) design pattern
* **Development Environment:** Eclipse IDE / VS Code, Git & GitHub

---

## 📂 Project Architecture

Crave-Cart/
│
├── src/main/java/
│   ├── com.crave.cart.beans/       # POJO classes (User, Food, Order, Cart)
│   ├── com.crave.cart.dao/         # Data Access Objects (Database operations)
│   ├── com.crave.cart.db/          # Database connection utility
│   └── com.crave.cart.servlet/     # Controller Servlets (Auth, Admin, Orders)
│
├── src/main/webapp/
│   ├── admin/                      # Admin dashboard & management pages
│   ├── css/                        # Custom stylesheets
│   ├── js/                         # JavaScript files
│   ├── WEB-INF/                    # Configuration and protected views
│   └── index.jsp                   # Landing page
│
└── pom.xml / .classpath            # Project configuration files


## ⚙️ Setup and Installation
Clone the Repository:
git clone [Amishaprasad28](https://github.com/Amishaprasad28)

Import into IDE:  Open Eclipse IDE (Enterprise Edition) or VS Code.

Import the project as an Existing Maven Project or Dynamic Web Project.

Configure Database:
Create a MySQL database named crave_cart.
Execute your database initialization scripts/tables (users, foods, orders, order_items).
Update your database credentials in your DB connection utility class (e.g., DBConnection.java).
Run on Server:
Configure Apache Tomcat 9 in your IDE server runtime.
Right-click the project -> Run As -> Run on Server.
Open your browser and navigate to: http://localhost:8080/Crave-Cart/

## 👩‍💻 Author

- **Amisha Prasad** — [Amishaprasad28](https://github.com/Amishaprasad28)
**Repository:** [Crave-Cart](https://github.com/Amishaprasad28/Crave-Cart)
