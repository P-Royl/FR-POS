const service = require(
  "../services/ingredient.service"
);

const createIngredient = async (
  req,
  res
) => {
  try {
    const result =
      await service.createIngredient(
        req.body
      );

    res.status(201).json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

const getIngredients = async (
  req,
  res
) => {
  try {
    const result =
      await service.getIngredients();

    res.json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

const getIngredientById = async (
  req,
  res
) => {
  try {
    const result =
      await service.getIngredientById(
        req.params.id
      );

    res.json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

const updateIngredient = async (
  req,
  res
) => {
  try {
    const result =
      await service.updateIngredient(
        req.params.id,
        req.body
      );

    res.json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

const deleteIngredient = async (
  req,
  res
) => {
  try {
    const result =
      await service.deleteIngredient(
        req.params.id
      );

    res.json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

module.exports = {
  createIngredient,
  getIngredients,
  getIngredientById,
  updateIngredient,
  deleteIngredient,
};