const mongoose = require('mongoose');
const User = require('./models/User');
require('dotenv').config();

// Connect to MongoDB
const connectDB = async () => {
  try {
    const conn = await mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/finance_app');
    console.log(`MongoDB Connected: ${conn.connection.host}`);
  } catch (error) {
    console.error('Error connecting to MongoDB:', error.message);
    process.exit(1);
  }
};

// Create admin user
const createAdmin = async () => {
  try {
    await connectDB();

    // Check if admin already exists
    const existingAdmin = await User.findOne({
      $or: [
        { email: 'admin@financeapp.com' },
        { name: 'Admin' }
      ]
    });

    if (existingAdmin) {
      console.log('Admin user already exists!');
      console.log('Email:', existingAdmin.email);
      console.log('Name:', existingAdmin.name);
      console.log('Role:', existingAdmin.role);
      process.exit(0);
    }

    // Create admin user
    const admin = await User.create({
      name: 'Admin',
      email: 'admin@financeapp.com',
      password: 'Admin@123',
      mobile: '1234567890',
      role: 'admin'
    });

    console.log('✅ Admin user created successfully!');
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    console.log('Login Credentials:');
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    console.log('Username: Admin');
    console.log('Email: admin@financeapp.com');
    console.log('Password: Admin@123');
    console.log('Role: admin');
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    console.log('\nYou can now login with:');
    console.log('  - Username: "Admin"');
    console.log('  - Password: "Admin@123"');
    console.log('\nOr with email:');
    console.log('  - Email: "admin@financeapp.com"');
    console.log('  - Password: "Admin@123"');

    process.exit(0);
  } catch (error) {
    console.error('Error creating admin user:', error.message);
    if (error.code === 11000) {
      console.error('User with this email or name already exists!');
    }
    process.exit(1);
  }
};

// Run the script
createAdmin();

