import express sfrom "express";
import { authenticationRouter } from "./src/authentication/authenticationRouter";

const app: Express = express();
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.get("/authentication", authenticationRouter);

app.listen(3000, () => { });

export default { app };