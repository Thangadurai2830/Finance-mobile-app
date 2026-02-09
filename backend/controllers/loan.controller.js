const Loan = require('../models/Loan');

// Helper function to calculate loan details
const calculateLoanDetails = (principalAmount, interestRate, totalDays) => {
  const interest = (principalAmount * interestRate * totalDays) / (100 * 365);
  const totalAmount = principalAmount + interest;
  const dailyAmount = totalAmount / totalDays;
  const remainingAmount = totalAmount;
  const daysRemaining = totalDays;
  
  const startDate = new Date();
  const expectedEndDate = new Date(startDate);
  expectedEndDate.setDate(expectedEndDate.getDate() + totalDays);
  
  return {
    dailyAmount: Math.round(dailyAmount * 100) / 100,
    totalAmount: Math.round(totalAmount * 100) / 100,
    remainingAmount: Math.round(remainingAmount * 100) / 100,
    daysRemaining,
    startDate,
    expectedEndDate
  };
};

// @desc    Create new loan
// @route   POST /api/loans
// @access  Private/Admin
exports.createLoan = async (req, res) => {
  try {
    const {
      customerId,
      customerName,
      customerMobile,
      principalAmount,
      interestRate,
      totalDays,
      paymentFrequency
    } = req.body;

    // Validation
    if (!customerId || !customerName || !customerMobile || !principalAmount || !interestRate || !totalDays) {
      return res.status(400).json({
        success: false,
        message: 'Please provide all required fields'
      });
    }

    // Calculate loan details
    const loanDetails = calculateLoanDetails(
      parseFloat(principalAmount),
      parseFloat(interestRate),
      parseInt(totalDays)
    );

    // Create loan
    const loan = await Loan.create({
      customerId,
      customerName,
      customerMobile,
      principalAmount: parseFloat(principalAmount),
      interestRate: parseFloat(interestRate),
      totalDays: parseInt(totalDays),
      paymentFrequency: paymentFrequency || 'daily',
      ...loanDetails,
      paidAmount: 0,
      daysPaid: 0,
      status: 'active',
      payments: []
    });

    res.status(201).json({
      success: true,
      message: 'Loan created successfully',
      loan
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message || 'Failed to create loan'
    });
  }
};

// @desc    Get all loans
// @route   GET /api/loans
// @access  Private
exports.getAllLoans = async (req, res) => {
  try {
    const { status, search } = req.query;
    const user = req.user;
    
    let query = {};
    
    // If customer, only show their loans
    if (user.role === 'customer') {
      query.customerId = user.customerId || user._id.toString();
    }
    
    if (status) {
      query.status = status;
    }
    
    if (search) {
      query.$or = [
        { customerName: { $regex: search, $options: 'i' } },
        { customerMobile: { $regex: search, $options: 'i' } },
        { customerId: { $regex: search, $options: 'i' } }
      ];
    }

    const loans = await Loan.find(query)
      .sort({ createdAt: -1 })
      .lean();

    // Update calculations for each loan
    loans.forEach(loan => {
      const loanObj = new Loan(loan);
      loanObj.updateCalculations();
      Object.assign(loan, loanObj.toObject());
    });

    res.status(200).json({
      success: true,
      count: loans.length,
      loans
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message || 'Failed to get loans'
    });
  }
};

// @desc    Get loan by ID
// @route   GET /api/loans/:id
// @access  Private
exports.getLoanById = async (req, res) => {
  try {
    const loan = await Loan.findById(req.params.id);

    if (!loan) {
      return res.status(404).json({
        success: false,
        message: 'Loan not found'
      });
    }

    // Check if user has access
    const user = req.user;
    if (user.role === 'customer' && loan.customerId !== user.customerId && loan.customerId !== user._id.toString()) {
      return res.status(403).json({
        success: false,
        message: 'Access denied'
      });
    }

    // Update calculations
    loan.updateCalculations();
    await loan.save();

    res.status(200).json({
      success: true,
      loan
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message || 'Failed to get loan'
    });
  }
};

// @desc    Get customer loans
// @route   GET /api/loans/customer/:customerId
// @access  Private
exports.getCustomerLoans = async (req, res) => {
  try {
    const { customerId } = req.params;
    const user = req.user;

    // Check if user has access
    if (user.role === 'customer' && customerId !== user.customerId && customerId !== user._id.toString()) {
      return res.status(403).json({
        success: false,
        message: 'Access denied'
      });
    }

    const loans = await Loan.find({ customerId })
      .sort({ createdAt: -1 })
      .lean();

    // Update calculations for each loan
    loans.forEach(loan => {
      const loanObj = new Loan(loan);
      loanObj.updateCalculations();
      Object.assign(loan, loanObj.toObject());
    });

    res.status(200).json({
      success: true,
      count: loans.length,
      loans
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message || 'Failed to get customer loans'
    });
  }
};

