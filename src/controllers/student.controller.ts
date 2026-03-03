import { students } from "../schema";
import { createDb } from "../db";

export const getStudents = async (c: any) => {
  const db = createDb(c.env.DB);

  const result = await db.select().from(students);

  return c.json(result);
};