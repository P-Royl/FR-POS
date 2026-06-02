const service = require(
  "../services/combo.service"
);

const createComboItem = async (
  req,
  res
) => {
  try {
    const result =
      await service.createComboItem(
        req.body
      );

    res.status(201).json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

const getComboItems = async (
  req,
  res
) => {
  try {
    const result =
      await service.getComboItems();

    res.json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

module.exports = {
  createComboItem,
  getComboItems,
};