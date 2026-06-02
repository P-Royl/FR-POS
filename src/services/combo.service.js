const prisma = require("../config/prisma");

const createComboItem = async (data) => {
  return await prisma.comboItem.create({
    data: {
      comboId: data.comboId,
      productId: data.productId,
      qty: data.qty,
    },
  });
};

const getComboItems = async () => {
  return await prisma.comboItem.findMany({
    include: {
      combo: true,
      product: true,
    },
  });
};

module.exports = {
  createComboItem,
  getComboItems,
};