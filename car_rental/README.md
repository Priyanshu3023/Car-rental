# 🚗 DriveEasy Rentals - Car Rental Management System

A modern, responsive car rental management system built with Node.js, Express, MySQL, and vanilla JavaScript.

## ✨ Features

- **Vehicle Management**: Browse and search available cars by category
- **Real-time Booking**: Book vehicles with date validation and availability checking
- **Customer Management**: Manage customer information and booking history
- **Return Processing**: Handle vehicle returns with condition assessment
- **Responsive Design**: Works seamlessly on desktop and mobile devices
- **Modern UI**: Beautiful coral and teal gradient theme with smooth animations

## 🛠️ Tech Stack

**Backend:**
- Node.js
- Express.js
- MySQL
- CORS enabled for cross-origin requests

**Frontend:**
- HTML5
- CSS3 (with modern gradients and animations)
- Vanilla JavaScript
- Responsive design

## 📋 Prerequisites

Before running this project, make sure you have:

- Node.js (v14 or higher)
- MySQL Server
- npm or yarn package manager

## 🚀 Installation & Setup

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd car_rental
```

### 2. Backend Setup
```bash
cd backend
npm install
```

### 3. Database Configuration
1. Create a MySQL database
2. Copy `.env.example` to `.env` and update your database credentials:
```env
# Database Configuration
DB_HOST=localhost
DB_USER=your_mysql_username
DB_PASSWORD=your_mysql_password
DB_NAME=autorent_pro_db_modified
DB_PORT=3306

# Server Configuration
PORT=3005
NODE_ENV=development
```

### 4. Initialize Database
Run the database setup script:
```bash
# For Windows (PowerShell)
Get-Content setup-database-new.sql | mysql -u your_username -p

# For Linux/Mac
mysql -u your_username -p < setup-database-new.sql
```

### 5. Start the Backend Server
```bash
npm start
```
The server will run on `http://localhost:3005`

### 6. Frontend Setup
Open `frontend/index.html` in your browser or serve it using a local server:
```bash
# Using Python (if installed)
cd ../frontend
python -m http.server 8000

# Using Node.js live-server (if installed globally)
live-server
```

## 📁 Project Structure

```
car_rental/
├── backend/
│   ├── config/
│   ├── routes/
│   ├── .env
│   ├── .env.example
│   ├── app.js
│   ├── package.json
│   ├── setup-database.sql
│   └── setup-database-new.sql
├── frontend/
│   ├── index.html
│   ├── styles.css
│   └── script.js
├── .gitignore
└── README.md
```

## 🎯 Usage

### For Customers:
1. **Browse Vehicles**: View available cars by category (Economy, Compact, SUV, Luxury)
2. **Book a Car**: Select dates, choose a vehicle, and complete booking form
3. **View Bookings**: Check your booking history using your email
4. **Return Vehicle**: Process returns with condition assessment

### For Administrators:
- Vehicle availability is automatically managed
- Booking conflicts are prevented
- Customer data is stored securely
- Return processing includes damage assessment

## 🎨 Customization

The project uses a modern coral and teal gradient theme. To customize:

1. **Colors**: Update CSS variables in `frontend/styles.css`
2. **Car Data**: Modify the cars array in `frontend/script.js` or database
3. **Features**: Add new functionality in the respective backend routes

## 🔧 API Endpoints

- `GET /api/cars` - Get all available cars
- `POST /api/bookings` - Create a new booking
- `GET /api/bookings/:email` - Get bookings by email
- `PUT /api/bookings/:id/cancel` - Cancel a booking
- `POST /api/returns` - Process vehicle return

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🐛 Troubleshooting

**Port Already in Use:**
- Change the PORT in `.env` file to an available port

**Database Connection Issues:**
- Verify MySQL is running
- Check database credentials in `.env`
- Ensure the database exists

**Images Not Loading:**
- Check internet connection for external image URLs
- Images will fallback to placeholder if unavailable

## 📞 Support

If you encounter any issues or have questions, please create an issue in the GitHub repository.

---

**Made with ❤️ for car rental management**