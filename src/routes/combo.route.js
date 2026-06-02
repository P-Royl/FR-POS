const express = require("express");

const router = express.Router();

const controller = require(
  "../controllers/combo.controller"
);

router.post(
  "/",
  controller.createComboItem
);

router.get(
  "/",
  controller.getComboItems
);

module.exports = router;