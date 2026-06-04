const express = require("express");
const router = express.Router();

const inventoryLogsController = require("../controllers/inventoryLogs.controller");

router.get("/", inventoryLogsController.getAllLogs);

module.exports = router;