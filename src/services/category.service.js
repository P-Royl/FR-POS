const prisma = require(
  "../config/prisma"
);

const createCategory = async (data) => {
  return await prisma.category.create({
    data: {
      name: data.name,
    },
  });
};

const getCategories = async () => {
  return await prisma.category.findMany();
};

module.exports = {
  createCategory,
  getCategories,
};