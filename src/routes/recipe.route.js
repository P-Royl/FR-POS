const express = require("express");

const router = express.Router();

const controller = require(
  "../controllers/recipe.controller"
);

router.post("/", controller.createRecipe);

router.get("/", controller.getRecipes);

module.exports = router;