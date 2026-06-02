const express = require("express");

const router = express.Router();

const verifyToken = require(
  "../middlewares/auth.middleware"
);

const checkRole = require(
  "../middlewares/role.middleware"
);

const productService = require(
  "../services/product.service"
);

router.post(
  "/",
  verifyToken,
  checkRole("SUPER_ADMIN", "ADMIN"),
  async (req, res) => {
    try {
      const product =
        await productService.createProduct(
          req.body
        );

      res.json(product);
    } catch (err) {
      res.status(500).json({
        message: err.message,
      });
    }
  }
);

router.get(
  "/",
  verifyToken,
  async (req, res) => {
    const products =
      await productService.getProducts();

    res.json(products);
  }
);

module.exports = router;