const jwt = require("jsonwebtoken");

const verifyToken = (
  req,
  res,
  next
) => {
  try {
    const authHeader =
      req.headers.authorization;

    if (!authHeader) {
      return res.status(401).json({
        message: "Token missing",
      });
    }

    const token =
      authHeader.split(" ")[1];

    if (!token) {
      return res.status(401).json({
        message: "Invalid token",
      });
    }

    const decoded = jwt.verify(
      token.trim(),
      process.env.JWT_SECRET
    );

    req.user = decoded;

    next();
  } catch (err) {
    res.status(401).json({
      message: "Unauthorized",
    });
  }
};

module.exports = verifyToken;