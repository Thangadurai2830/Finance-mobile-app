const express = require('express');
const router = express.Router();
const {
  createLoan,
  getAllLoans,
  getLoanById,
  getCustomerLoans
} = require('../controllers/loan.controller');
const { authenticate, isAdmin } = require('../middleware/auth.middleware');

// All routes require authentication
router.use(authenticate);

// Create loan (Admin only)
router.post('/', isAdmin, createLoan);

// Get all loans
router.get('/', getAllLoans);

// Get customer loans
router.get('/customer/:customerId', getCustomerLoans);

// Get loan by ID
router.get('/:id', getLoanById);

module.exports = router;

