import { Hono } from "hono";
import { studentRoutes } from "./routes/student.routes";

const app = new Hono<{ Bindings: Env }>();

app.route("/api/students", studentRoutes);

export default app;