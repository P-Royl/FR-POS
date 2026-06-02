const prisma = require("../config/prisma");

const createOrder = async (
  userId,
  data
) => {
  return await prisma.$transaction(
    async (tx) => {
      let total = 0;

      // CREATE ORDER
      const order = await tx.order.create({
        data: {
          userId,
          total: 0,
          status: "PENDING",
        },
      });

      for (const item of data.items) {
        // GET PRODUCT
        const product =
          await tx.product.findUnique({
            where: {
              id: item.productId,
            },

            include: {
              recipes: {
                include: {
                  ingredient: true,
                },
              },

              comboParent: {
                include: {
                  product: {
                    include: {
                      recipes: {
                        include: {
                          ingredient: true,
                        },
                      },
                    },
                  },
                },
              },
            },
          });

        if (!product) {
          throw new Error(
            "Product not found"
          );
        }

        // TOTAL
        total +=
          Number(product.price) *
          item.quantity;

        // CREATE ORDER ITEM
        await tx.orderItem.create({
          data: {
            orderId: order.id,
            productId: product.id,
            quantity: item.quantity,
            price: product.price,
          },
        });

        // =========================
        // NORMAL PRODUCT
        // =========================

        if (product.type !== "COMBO") {
          for (const recipe of product.recipes) {
            const deductQty =
              Number(recipe.quantity) *
              item.quantity;

            // CHECK STOCK
            const ingredient =
              await tx.ingredient.findUnique({
                where: {
                  id: recipe.ingredientId,
                },
              });

            if (
              Number(
                ingredient.stockQty
              ) < deductQty
            ) {
              throw new Error(
                `${ingredient.name} out of stock`
              );
            }

            // DEDUCT STOCK
            await tx.ingredient.update({
              where: {
                id: ingredient.id,
              },

              data: {
                stockQty: {
                  decrement:
                    deductQty,
                },
              },
            });

            // INVENTORY LOG
            await tx.inventoryLog.create({
              data: {
                ingredientId:
                  ingredient.id,

                action: "ORDER",

                quantity:
                  deductQty * -1,

                note: `Order #${order.id}`,
              },
            });
          }
        }

        // =========================
        // COMBO PRODUCT
        // =========================

        if (product.type === "COMBO") {
          for (const combo of product.comboParent) {
            const childProduct =
              combo.product;

            for (const recipe of childProduct.recipes) {
              const deductQty =
                Number(recipe.quantity) *
                combo.qty *
                item.quantity;

              // CHECK STOCK
              const ingredient =
                await tx.ingredient.findUnique({
                  where: {
                    id: recipe.ingredientId,
                  },
                });

              if (
                Number(
                  ingredient.stockQty
                ) < deductQty
              ) {
                throw new Error(
                  `${ingredient.name} out of stock`
                );
              }

              // DEDUCT STOCK
              await tx.ingredient.update({
                where: {
                  id: ingredient.id,
                },

                data: {
                  stockQty: {
                    decrement:
                      deductQty,
                  },
                },
              });

              // INVENTORY LOG
              await tx.inventoryLog.create({
                data: {
                  ingredientId:
                    ingredient.id,

                  action: "ORDER",

                  quantity:
                    deductQty * -1,

                  note: `Combo Order #${order.id}`,
                },
              });
            }
          }
        }
      }

      // UPDATE TOTAL
      await tx.order.update({
        where: {
          id: order.id,
        },

        data: {
          total,
          status: "PAID",
        },
      });

      // RETURN ORDER
      return await tx.order.findUnique({
        where: {
          id: order.id,
        },

        include: {
          orderItems: {
            include: {
              product: true,
            },
          },

          user: {
            select: {
              id: true,
              name: true,
              email: true,
              role: true,
            },
          },
        },
      });
    }
  );
};

const getOrders = async () => {
  return await prisma.order.findMany({
    include: {
      orderItems: {
        include: {
          product: true,
        },
      },

      user: {
        select: {
          id: true,
          name: true,
          email: true,
          role: true,
        },
      },
    },

    orderBy: {
      createdAt: "desc",
    },
  });
};

const getOrderById = async (id) => {
  return await prisma.order.findUnique({
    where: {
      id: Number(id),
    },

    include: {
      orderItems: {
        include: {
          product: true,
        },
      },

      user: {
        select: {
          id: true,
          name: true,
          email: true,
          role: true,
        },
      },
    },
  });
};

module.exports = {
  createOrder,
  getOrders,
  getOrderById,
};
