const service = require(
  "../services/order.service"
);

const createOrder = async (
  req,
  res
) => {
  try {
    const result =
      await service.createOrder(
        req.user.id,
        req.body
      );

    res.status(201).json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

const getOrders = async (
  req,
  res
) => {
  try {
    const result =
      await service.getOrders();

    res.json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

module.exports = {
  createOrder,
  getOrders,
};