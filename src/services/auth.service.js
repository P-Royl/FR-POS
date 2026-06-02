const prisma = require("../config/prisma");

const bcrypt = require("bcryptjs");

const jwt = require("jsonwebtoken");

const {
  sendOtpMail,
} = require("../utils/mail");

// REGISTER
const register = async (data) => {
  const {
    name,
    email,
    password,
  } = data;

  const exist =
    await prisma.user.findUnique({
      where: { email },
    });

  if (exist) {
    throw new Error(
      "Email already exists"
    );
  }

  const hashedPassword =
    await bcrypt.hash(password, 10);

  const otp = Math.floor(
    100000 + Math.random() * 900000
  ).toString();

  const user =
    await prisma.user.create({
      data: {
        name,
        email,
        password: hashedPassword,
        role: "CASHIER",
        otpCode: otp,
        otpExpired: new Date(
          Date.now() + 5 * 60 * 1000
        ),
      },
    });

  await sendOtpMail(email, otp);

  return {
    message:
      "Register success. Verify OTP sent to email",
  };
};

// VERIFY OTP
const verifyOtp = async (
  email,
  otp
) => {
  const user =
    await prisma.user.findUnique({
      where: { email },
    });

  if (!user) {
    throw new Error(
      "User not found"
    );
  }

  if (user.otpCode !== otp) {
    throw new Error(
      "Invalid OTP"
    );
  }

  if (
    new Date() > user.otpExpired
  ) {
    throw new Error(
      "OTP expired"
    );
  }

  await prisma.user.update({
    where: {
      id: user.id,
    },
    data: {
      isVerified: true,
      otpCode: null,
      otpExpired: null,
    },
  });

  return {
    message:
      "Verify success",
  };
};

// LOGIN
const login = async (data) => {
  const {
    email,
    password,
  } = data;

  const user =
    await prisma.user.findUnique({
      where: { email },
    });

  if (!user) {
    throw new Error(
      "Email not found"
    );
  }

  if (!user.isVerified) {
    throw new Error(
      "Email not verified"
    );
  }

  const isMatch =
    await bcrypt.compare(
      password,
      user.password
    );

  if (!isMatch) {
    throw new Error(
      "Wrong password"
    );
  }

  const token = jwt.sign(
    {
      id: user.id,
      role: user.role,
    },
    process.env.JWT_SECRET,
    {
      expiresIn: "7d",
    }
  );

  return {
    token,
    user,
  };
};

// GET USERS
const getAllUsers =
  async () => {
    return await prisma.user.findMany({
      select: {
        id: true,
        name: true,
        email: true,
        role: true,
        isVerified: true,
        createdAt: true,
      },
    });
  };

module.exports = {
  register,
  verifyOtp,
  login,
  getAllUsers,
};