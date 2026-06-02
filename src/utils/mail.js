const nodemailer = require("nodemailer");

const transporter = nodemailer.createTransport({
  service: "gmail",
  auth: {
    user: process.env.MAIL_USER,
    pass: process.env.MAIL_PASS,
  },
});

const sendOtpMail = async (
  to,
  otp
) => {
  await transporter.sendMail({
    from: process.env.MAIL_USER,
    to,
    subject: "FRPOS Verify OTP",
    html: `
      <h2>Your OTP Code</h2>
      <h1>${otp}</h1>
    `,
  });
};

module.exports = {
  sendOtpMail,
};