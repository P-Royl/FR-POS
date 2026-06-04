const { PrismaClient } = require("@prisma/client");

const prisma = new PrismaClient();

const getAllLogs = async () => {
  return await prisma.inventoryLog.findMany({
    include: {
      ingredient: true,
    },
    orderBy: {
      createdAt: "desc",
    },
  });
};

module.exports = {
  getAllLogs,
};