const prisma = require("../config/prisma");

const createIngredient = async (data) => {
  return await prisma.ingredient.create({
    data: {
      name: data.name,
      unit: data.unit,
      stockQty: data.stockQty,
    },
  });
};

const getIngredients = async () => {
  return await prisma.ingredient.findMany();
};

const getIngredientById = async (id) => {
  return await prisma.ingredient.findUnique({
    where: {
      id: Number(id),
    },
  });
};

const updateIngredient = async (
  id,
  data
) => {
  return await prisma.ingredient.update({
    where: {
      id: Number(id),
    },
    data: {
      name: data.name,
      unit: data.unit,
      stockQty: data.stockQty,
    },
  });
};

const deleteIngredient = async (id) => {
  return await prisma.ingredient.delete({
    where: {
      id: Number(id),
    },
  });
};

module.exports = {
  createIngredient,
  getIngredients,
  getIngredientById,
  updateIngredient,
  deleteIngredient,
};