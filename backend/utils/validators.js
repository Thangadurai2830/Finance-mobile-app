// Validation utilities

exports.validateEmail = (email) => {
  const re = /^\S+@\S+\.\S+$/;
  return re.test(email);
};

exports.validateMobile = (mobile) => {
  const re = /^\d{10}$/;
  return re.test(mobile);
};

exports.validatePassword = (password) => {
  return password && password.length >= 6;
};

exports.validateLoanAmount = (amount) => {
  return amount && amount > 0;
};

exports.validateInterestRate = (rate) => {
  return rate && rate >= 0 && rate <= 100;
};

exports.validateDays = (days) => {
  return days && days > 0 && Number.isInteger(days);
};

