const service = require(
  "../services/recipe.service"
);

const createRecipe = async (
  req,
  res
) => {
  try {
    const result =
      await service.createRecipe(
        req.body
      );

    res.status(201).json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

const getRecipes = async (
  req,
  res
) => {
  try {
    const result =
      await service.getRecipes();

    res.json(result);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

module.exports = {
  createRecipe,
  getRecipes,
};