const express = require("express");

const router =
  express.Router();

const authController =
  require(
    "../controllers/auth.controller"
  );

const verifyToken =
  require(
    "../middlewares/auth.middleware"
  );

const checkRole =
  require(
    "../middlewares/role.middleware"
  );

// PUBLIC
router.post(
  "/register",
  authController.register
);

router.post(
  "/verify-otp",
  authController.verifyOtp
);

router.post(
  "/login",
  authController.login
);

// PRIVATE
router.get(
  "/users",
  verifyToken,
  checkRole("SUPER_ADMIN"),
  authController.getAllUsers
);

module.exports = router;