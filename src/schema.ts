import { sqliteTable, text, integer } from "drizzle-orm/sqlite-core";

export const students = sqliteTable("students", {
  id: integer("id").primaryKey(),
  studentCode: text("student_code"),
  firstName: text("first_name"),
  lastName: text("last_name"),
  username: text("username"),
});