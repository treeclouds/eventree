import { OpenAPIRegistry } from "@asteasolutions/zod-to-openapi";
import express, { type Router } from "express";
import { z } from "zod";

// import { createApiResponse } from "@/api-docs/openAPIResponseBuilders";
// import { GetUserSchema, UserSchema } from "@/api/user/userModel";
import { validateRequest } from "@/common/utils/httpHandlers";
import { authenticationController } from "./authenticationController";

export const authenticationRegistry = new OpenAPIRegistry();
export const authenticationRouter: Router = express.Router();

// userRegistry.register("User", UserSchema);

authenticationRegistry.registerPath({
    method: "get",
    path: "/",
    tags: ["User"],
    responses: {},
});

authenticationRouter.get("/", authenticationController.getUsers);
