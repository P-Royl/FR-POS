const inventoryLogsService = require("../services/inventoryLogs.service");

const getAllLogs = async (req, res) => {
  try {
    const logs = await inventoryLogsService.getAllLogs();

    res.json(logs);
  } catch (error) {
    res.status(500).json({
      message: error.message,
    });
  }
};

module.exports = {
  getAllLogs,
};