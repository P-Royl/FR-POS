const inventoryService = require("../services/inventory.service");

const importStock = async (
  req,
  res
) => {
  try {
    const {
      ingredientId,
      quantity,
      note,
    } = req.body;

    const result =
      await inventoryService.importStock(
        ingredientId,
        Number(quantity),
        note
      );

    res.json(result);
  } catch (error) {
    res.status(500).json({
      message: error.message,
    });
  }
};

module.exports = {
  importStock,
};