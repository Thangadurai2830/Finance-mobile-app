const express = require('express');
const router = express.Router();
const {
  getUserById,
  getAllUsers
} = require('../controllers/user.controller');
const { authenticate, isAdmin } = require('../middleware/auth.middleware');

// All routes require authentication
router.use(authenticate);

// Get user by ID
router.get('/:id', getUserById);

// Get all users (Admin only)
router.get('/', isAdmin, getAllUsers);

module.exports = router;

