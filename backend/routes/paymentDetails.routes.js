const express = require('express');
const router = express.Router();
const {
  getPaymentDetails,
  updatePaymentDetails
} = require('../controllers/paymentDetails.controller');
const { authenticate, isAdmin } = require('../middleware/auth.middleware');

// All routes require authentication
router.use(authenticate);

// Get payment details
router.get('/', getPaymentDetails);

// Update payment details (Admin only)
router.put('/', isAdmin, updatePaymentDetails);

module.exports = router;

