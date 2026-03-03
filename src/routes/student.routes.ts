import { Hono } from "hono";
import { getStudents } from "../controllers/student.controller";

export const studentRoutes = new Hono();

studentRoutes.get("/", getStudents);