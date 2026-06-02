const express = require("express");

const router = express.Router();

const controller = require(
  "../controllers/ingredient.controller"
);

router.post("/", controller.createIngredient);

router.get("/", controller.getIngredients);

router.get("/:id", controller.getIngredientById);

router.put("/:id", controller.updateIngredient);

router.delete("/:id", controller.deleteIngredient);

module.exports = router;