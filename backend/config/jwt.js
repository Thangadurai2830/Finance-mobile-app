module.exports = {
  secret: process.env.JWT_SECRET || 'finance_app_jwt_secret_key_2024',
  expiresIn: process.env.JWT_EXPIRE || '7d'
};

