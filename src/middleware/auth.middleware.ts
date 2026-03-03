import { verify } from "hono/jwt";
import { Context, Next } from "hono";

export const authMiddleware = async (c: Context, next: Next) => {
  const authHeader = c.req.header("Authorization");

  if (!authHeader) {
    return c.json({ error: "Unauthorized" }, 401);
  }

  const token = authHeader.split(" ")[1];

  try {
    const payload = await verify(
      token,
      c.env.JWT_SECRET,
      "HS256"
    );

    c.set("user", payload);

    await next();
  } catch (err) {
    return c.json({ error: "Invalid token" }, 401);
  }
};