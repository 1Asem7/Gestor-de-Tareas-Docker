const express = require("express");
const bodyParser = require("body-parser");
const fs = require("fs");
const path = require("path");

const app = express();
const PORT = 3000;

// Middleware
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));
app.use(express.static("public"));

// Ruta del archivo de tareas
const tasksFile = path.join(__dirname, "tasks.json");

// Función para leer las tareas desde el archivo JSON
function getTasks() {
  try {
    if (fs.existsSync(tasksFile)) {
      const data = fs.readFileSync(tasksFile, "utf-8");
      return JSON.parse(data);
    }
  } catch (error) {
    console.error("Error al leer las tareas:", error);
  }
  return [];
}

// Función para guardar las tareas en el archivo JSON
function saveTasks(tasks) {
  try {
    fs.writeFileSync(tasksFile, JSON.stringify(tasks, null, 2));
  } catch (error) {
    console.error("Error al guardar las tareas:", error);
  }
}

// Servir el archivo HTML principal
app.get("/", (req, res) => {
  res.sendFile(path.join(__dirname, "public", "index.html"));
});

// API: Obtener todas las tareas
app.get("/api/tasks", (req, res) => {
  const tasks = getTasks();
  res.json(tasks);
});

// API: Agregar una nueva tarea
app.post("/api/tasks", (req, res) => {
  const { title } = req.body;

  if (!title || title.trim() === "") {
    return res
      .status(400)
      .json({ error: "El título de la tarea es requerido" });
  }

  const tasks = getTasks();
  const newTask = {
    id: Date.now(),
    title: title.trim(),
    completed: false,
    createdAt: new Date().toISOString(),
  };

  tasks.push(newTask);
  saveTasks(tasks);

  res.status(201).json(newTask);
});

// API: Actualizar una tarea (marcar como completada)
app.put("/api/tasks/:id", (req, res) => {
  const { id } = req.params;
  const { completed, title } = req.body;

  const tasks = getTasks();
  const taskIndex = tasks.findIndex((t) => t.id === parseInt(id));

  if (taskIndex === -1) {
    return res.status(404).json({ error: "Tarea no encontrada" });
  }

  if (completed !== undefined) {
    tasks[taskIndex].completed = completed;
  }

  if (title !== undefined && title.trim() !== "") {
    tasks[taskIndex].title = title.trim();
  }

  saveTasks(tasks);
  res.json(tasks[taskIndex]);
});

// API: Eliminar una tarea
app.delete("/api/tasks/:id", (req, res) => {
  const { id } = req.params;

  let tasks = getTasks();
  const originalLength = tasks.length;

  tasks = tasks.filter((t) => t.id !== parseInt(id));

  if (tasks.length === originalLength) {
    return res.status(404).json({ error: "Tarea no encontrada" });
  }

  saveTasks(tasks);
  res.json({ message: "Tarea eliminada exitosamente" });
});

// Iniciar el servidor
app.listen(PORT, "0.0.0.0", () => {
  console.log(`\n🚀 Servidor ejecutándose en http://localhost:${PORT}`);
  console.log(`📝 Gestor de Tareas Docker iniciado correctamente\n`);
});
