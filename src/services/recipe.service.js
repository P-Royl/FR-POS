const prisma = require("../config/prisma");

const createRecipe = async (data) => {
  return await prisma.recipe.create({
    data: {
      productId: data.productId,
      ingredientId: data.ingredientId,
      quantity: data.quantity,
    },
  });
};

const getRecipes = async () => {
  return await prisma.recipe.findMany({
    include: {
      product: true,
      ingredient: true,
    },
  });
};

module.exports = {
  createRecipe,
  getRecipes,
};