const prisma = require("../config/prisma");

const importStock = async (
  ingredientId,
  quantity,
  note
) => {
  const ingredient =
    await prisma.ingredient.findUnique({
      where: {
        id: ingredientId,
      },
    });

  if (!ingredient) {
    throw new Error("Ingredient not found");
  }

  await prisma.ingredient.update({
    where: {
      id: ingredientId,
    },

    data: {
      stockQty: {
        increment: quantity,
      },
    },
  });

  await prisma.inventoryLog.create({
    data: {
      ingredientId,
      action: "IMPORT",
      quantity,
      note,
    },
  });

  return await prisma.ingredient.findUnique({
    where: {
      id: ingredientId,
    },
  });
};

module.exports = {
  importStock,
};