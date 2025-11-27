import { Controller, Get, Req } from '@nestjs/common';
import { ClientsService } from './clients.service';
import { Request } from 'express';

@Controller('clients')
export class ClientsController {
  constructor(private readonly svc: ClientsService) {}

  @Get()
  async list(@Req() req: Request) {
    return this.svc.getAll();
  }

  @Get('me')
  me(@Req() req: Request & { client?: any }) {
    // retorna o client detectado pelo middleware
    return req.client || { message: 'Client not detected' };
  }
}
