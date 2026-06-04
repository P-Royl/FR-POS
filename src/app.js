const express = require("express");
const cors = require("cors");

const authRoutes = require("./routes/auth.route");
const productRoutes = require("./routes/product.route");
const categoryRoute = require("./routes/category.route");
const ingredientRoutes = require("./routes/ingredient.route");
const recipeRoutes = require("./routes/recipe.route");
const comboRoutes = require("./routes/combo.route");
const orderRoutes = require("./routes/order.route");
const inventoryLogsRoutes = require("./routes/inventoryLogs.route");
const inventoryRoutes = require("./routes/inventory.route");
const app = express();

app.use(cors());

app.use(express.json());

app.use("/api/auth", authRoutes);
app.use("/api/products", productRoutes);
app.use("/api/categories", categoryRoute);
app.use("/api/ingredients", ingredientRoutes);
app.use("/api/recipes", recipeRoutes);
app.use("/api/combo-items", comboRoutes);
app.use("/api/orders", orderRoutes);
app.use("/api/inventory-logs", inventoryLogsRoutes);
app.use("/api/inventory", inventoryRoutes);

module.exports = app;