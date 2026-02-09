const mongoose = require('mongoose');

const paymentDetailsSchema = new mongoose.Schema({
  qrCodeUrl: {
    type: String,
    default: ''
  },
  upiId: {
    type: String,
    default: ''
  },
  bankName: {
    type: String,
    default: ''
  },
  accountNumber: {
    type: String,
    default: ''
  },
  ifscCode: {
    type: String,
    default: ''
  },
  accountHolderName: {
    type: String,
    default: ''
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
paymentDetailsSchema.pre('save', function(next) {
  this.updatedAt = Date.now();
  next();
});

// Create a singleton instance
paymentDetailsSchema.statics.getPaymentDetails = async function() {
  let details = await this.findOne();
  if (!details) {
    details = await this.create({});
  }
  return details;
};

module.exports = mongoose.model('PaymentDetails', paymentDetailsSchema);

