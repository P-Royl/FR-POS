const categoryService = require(
  "../services/category.service"
);

const createCategory = async (req, res) => {
  try {
    const category =
      await categoryService.createCategory(
        req.body
      );

    res.status(201).json(category);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

const getCategories = async (req, res) => {
  try {
    const categories =
      await categoryService.getCategories();

    res.json(categories);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
};

module.exports = {
  createCategory,
  getCategories,
};