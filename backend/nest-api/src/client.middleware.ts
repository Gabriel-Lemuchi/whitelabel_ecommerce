import { Injectable, NestMiddleware } from '@nestjs/common';
import { ClientsService } from './clients/clients.service';

@Injectable()
export class ClientResolverMiddleware implements NestMiddleware {
  constructor(private clientsService: ClientsService) {}

  use(req: any, res: any, next: Function) {
  const headerHostRaw = req.headers['x-client-host'];
  let rawHost: string | undefined = undefined;

  if (headerHostRaw) {
    rawHost = String(headerHostRaw).split(':')[0].trim().toLowerCase();
    // remover www.
    rawHost = rawHost.replace(/^www\./, '');
  }

  console.log("🔥 Host recebido (raw):", headerHostRaw, "-> normalizado:", rawHost);
  const client = this.clientsService.findByHost(rawHost);

  console.log("🔥 Client resolvido:", client ? client.id + " (" + client.name + ")" : null);
  req.client = client;

    next();
  }

}
