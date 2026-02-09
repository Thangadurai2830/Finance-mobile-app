const mongoose = require('mongoose');

const paymentSchema = new mongoose.Schema({
  amount: {
    type: Number,
    required: true,
    min: 0
  },
  paymentDate: {
    type: Date,
    default: Date.now
  },
  dayNumber: {
    type: Number,
    required: true,
    min: 1
  },
  paymentMethod: {
    type: String,
    enum: ['upi', 'qr', 'bank'],
    required: true
  },
  transactionId: {
    type: String,
    default: null
  },
  isVerified: {
    type: Boolean,
    default: false
  },
  createdAt: {
    type: Date,
    default: Date.now
  }
}, { _id: true });

const loanSchema = new mongoose.Schema({
  customerId: {
    type: String,
    required: [true, 'Customer ID is required'],
    ref: 'User'
  },
  customerName: {
    type: String,
    required: [true, 'Customer name is required']
  },
  customerMobile: {
    type: String,
    required: [true, 'Customer mobile is required']
  },
  principalAmount: {
    type: Number,
    required: [true, 'Principal amount is required'],
    min: [1, 'Principal amount must be greater than 0']
  },
  interestRate: {
    type: Number,
    required: [true, 'Interest rate is required'],
    min: [0, 'Interest rate cannot be negative']
  },
  totalDays: {
    type: Number,
    required: [true, 'Total days is required'],
    min: [1, 'Total days must be at least 1']
  },
  paymentFrequency: {
    type: String,
    enum: ['daily', 'weekly', 'monthly', 'yearly'],
    default: 'daily'
  },
  dailyAmount: {
    type: Number,
    required: true,
    min: 0
  },
  totalAmount: {
    type: Number,
    required: true,
    min: 0
  },
  paidAmount: {
    type: Number,
    default: 0,
    min: 0
  },
  remainingAmount: {
    type: Number,
    required: true,
    min: 0
  },
  daysPaid: {
    type: Number,
    default: 0,
    min: 0
  },
  daysRemaining: {
    type: Number,
    required: true,
    min: 0
  },
  startDate: {
    type: Date,
    default: Date.now
  },
  expectedEndDate: {
    type: Date,
    required: true
  },
  status: {
    type: String,
    enum: ['active', 'completed', 'overdue'],
    default: 'active'
  },
  payments: {
    type: [paymentSchema],
    default: []
  },
  createdAt: {
    type: Date,
    default: Date.now
  },
  updatedAt: {
    type: Date,
    default: Date.now
  }
});

// Update updatedAt on save
loanSchema.pre('save', function(next) {
  this.updatedAt = Date.now();
  next();
});

// Calculate remaining amount and days
loanSchema.methods.updateCalculations = function() {
  this.paidAmount = this.payments
    .filter(p => p.isVerified)
    .reduce((sum, p) => sum + p.amount, 0);
  
  this.remainingAmount = Math.max(0, this.totalAmount - this.paidAmount);
  this.daysPaid = this.payments.filter(p => p.isVerified).length;
  this.daysRemaining = Math.max(0, this.totalDays - this.daysPaid);
  
  // Update status
  if (this.remainingAmount <= 0 || this.daysRemaining <= 0) {
    this.status = 'completed';
  } else if (new Date() > this.expectedEndDate && this.remainingAmount > 0) {
    this.status = 'overdue';
  } else {
    this.status = 'active';
  }
};

module.exports = mongoose.model('Loan', loanSchema);

