import type { Request, RequestHandler, Response } from "express";

// import { userService } from "@/api/user/userService";
import { handleServiceResponse } from "@/common/utils/httpHandlers";

class AuthenticationController {
    public getUsers: RequestHandler = async (_req: Request, res: Response) => {
        // const serviceResponse = await userService.findAll();
        return handleServiceResponse({ data: ['st'] }, res);
    };

}

export const authenticationController = new AuthenticationController();