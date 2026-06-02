const authService = require(
  "../services/auth.service"
);

const register = async (
  req,
  res
) => {
  try {
    const result =
      await authService.register(
        req.body
      );

    res.json(result);
  } catch (err) {
    res.status(400).json({
      message: err.message,
    });
  }
};

const verifyOtp = async (
  req,
  res
) => {
  try {
    const result =
      await authService.verifyOtp(
        req.body.email,
        req.body.otp
      );

    res.json(result);
  } catch (err) {
    res.status(400).json({
      message: err.message,
    });
  }
};

const login = async (
  req,
  res
) => {
  try {
    const result =
      await authService.login(
        req.body
      );

    res.json({
      message:
        "Login success",
      data: result,
    });
  } catch (err) {
    res.status(400).json({
      message: err.message,
    });
  }
};

const getAllUsers =
  async (req, res) => {
    try {
      const users =
        await authService.getAllUsers();

      res.json(users);
    } catch (err) {
      res.status(500).json({
        message: err.message,
      });
    }
  };

module.exports = {
  register,
  verifyOtp,
  login,
  getAllUsers,
};