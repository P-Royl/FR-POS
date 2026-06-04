const express = require("express");

const router = express.Router();

const inventoryController = require(
  "../controllers/inventory.controller"
);

router.post(
  "/import",
  inventoryController.importStock
);

module.exports = router;