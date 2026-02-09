const express = require('express');
const router = express.Router();
const {
  makePayment,
  verifyPayment
} = require('../controllers/payment.controller');
const { authenticate, isAdmin } = require('../middleware/auth.middleware');

// All routes require authentication
router.use(authenticate);

// Make payment
router.post('/', makePayment);

// Verify payment (Admin only)
router.put('/:id/verify', isAdmin, verifyPayment);

module.exports = router;

