import "dotenv/config";
import express from "express";
import cors from "cors";
import helmet from "helmet";

const app = express();
const port = Number(process.env.PORT ?? 4000);

app.use(helmet());
app.use(cors({ origin: process.env.WEB_ORIGIN ?? "http://localhost:3000" }));
app.use(express.json({ limit: "1mb" }));

app.get("/health", (_req, res) => {
  res.json({ ok: true, service: "judaav-api", version: "0.1.0" });
});

app.get("/", (_req, res) => {
  res.json({ name: "judaav", message: "Welcome to the judaav API" });
});

app.listen(port, () => {
  console.log(`judaav API listening on http://localhost:${port}`);
});
